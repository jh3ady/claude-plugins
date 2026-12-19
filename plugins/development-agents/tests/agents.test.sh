#!/bin/sh
# Contract tests for the agent definitions.
# Run: sh plugins/development-agents/tests/agents.test.sh [agent-name]
set -u

HERE="$(cd "$(dirname "$0")" && pwd)"
PLUGIN="$HERE/.."
ROOT="$(cd "$HERE/../../.." && pwd)"
MARKETPLACE="$ROOT/.claude-plugin/marketplace.json"

if ! command -v jq >/dev/null 2>&1; then
  printf 'FAIL - jq is required to run these tests\n'
  exit 1
fi

pass=0
fail=0

ok() { pass=$((pass + 1)); printf 'ok   - %s\n' "$1"; }
ko() { fail=$((fail + 1)); printf 'FAIL - %s\n' "$1"; }

check() { # description status (0 means pass)
  if [ "$2" -eq 0 ]; then ok "$1"; else ko "$1"; fi
}

COMMON_CORE="jh3ady-pragmatism:pragmatism
jh3ady-test-driven-development:test-driven-development
jh3ady-testing-strategy:testing-strategy
jh3ady-clean-code:clean-code
jh3ady-simple-design:simple-design
jh3ady-simplicity-principles:simplicity-principles
jh3ady-solid-principles:solid-principles
jh3ady-secure-coding:secure-coding"

core_for() { # agent name
  case "$1" in
    software-engineer) printf '%s\njh3ady-commit-conventions:commit-conventions\n' "$COMMON_CORE" ;;
    code-reviewer) printf '%s\njh3ady-refactoring:code-smells\n' "$COMMON_CORE" ;;
  esac
}

# Frontmatter: the lines between the first two '---' lines (CR stripped).
frontmatter() {
  tr -d '\r' < "$1" | awk 'NR==1 && $0!="---" {exit} /^---[[:space:]]*$/ {n++; if (n==2) exit; next} n==1 {print}'
}

# Scalar field value, unquoted and trimmed.
field() { # file key
  frontmatter "$1" | awk -v key="$2" '
    index($0, key ":") == 1 {
      v = substr($0, length(key) + 2)
      gsub(/^[[:space:]]+|[[:space:]]+$/, "", v)
      gsub(/^["'\'']|["'\'']$/, "", v)
      print v; exit
    }'
}

# List field, one trimmed item per line, for the styles `[a, b]`, `a, b`
# and one `- item` per line.
list_field() { # file key
  frontmatter "$1" | awk -v key="$2" '
    function emit(x) { gsub(/^[[:space:]"'\'']+|[[:space:]"'\'']+$/, "", x); if (x != "") print x }
    index($0, key ":") == 1 {
      rest = substr($0, length(key) + 2)
      gsub(/^[[:space:]]+|[[:space:]]+$/, "", rest)
      if (rest == "") { inlist = 1; next }
      gsub(/[\[\]]/, "", rest)
      n = split(rest, a, ",")
      for (i = 1; i <= n; i++) emit(a[i])
      inlist = 0; next
    }
    inlist && /^[[:space:]]*-[[:space:]]/ { item = $0; sub(/^[[:space:]]*-[[:space:]]+/, "", item); emit(item); next }
    inlist && /^[^[:space:]-]/ { inlist = 0 }
  '
}

# Startup check items: the bullets between the `## Startup check` heading and
# the next heading, backticks stripped.
startup_check_items() { # file
  tr -d '\r' < "$1" | awk '
    /^## Startup check[[:space:]]*$/ { inside = 1; next }
    inside && /^#/ { exit }
    inside && /^-[[:space:]]/ { item = $0; sub(/^-[[:space:]]+/, "", item); gsub(/`/, "", item); gsub(/[[:space:]]+$/, "", item); print item }
  '
}

# Plugins of the preloaded skills, one per line.
preloaded_plugins() { # file
  list_field "$1" skills | sed 's/:.*//'
}

references_in() { # file
  grep -oE 'jh3ady-[a-z0-9-]+:[a-z0-9-]+' "$1" | sort -u
}

has_item() { # needle (stdin: items)
  grep -qx "$1"
}

check_agent() { # name
  name="$1"
  file="$PLUGIN/agents/$name.md"
  if [ ! -f "$file" ]; then
    ko "$name: file exists"
    return
  fi
  ok "$name: file exists"

  [ "$(field "$file" name)" = "$name" ]; check "$name: name field is $name" $?
  [ "$(field "$file" model)" = "inherit" ]; check "$name: model is inherit" $?
  [ -n "$(field "$file" description)" ]; check "$name: description is not empty" $?
  case "$(field "$file" color)" in
    blue | cyan | green | yellow | magenta | red) status=0 ;;
    *) status=1 ;;
  esac
  check "$name: color is valid" $status

  expected="$(core_for "$name" | sort)"
  actual="$(list_field "$file" skills | sort)"
  [ "$expected" = "$actual" ]; check "$name: preloads exactly the core" $?

  listed="$(startup_check_items "$file" | sort)"
  [ -n "$listed" ] && [ "$listed" = "$actual" ]; check "$name: startup check lists exactly the core" $?

  list_field "$file" disallowedTools | has_item Agent; check "$name: disallows Agent" $?

  if [ "$name" = "code-reviewer" ]; then
    denied="$(list_field "$file" disallowedTools)"
    status=0
    for tool in Edit Write NotebookEdit; do
      printf '%s\n' "$denied" | has_item "$tool" || status=1
    done
    check "$name: disallows Edit, Write and NotebookEdit" $status
  fi

  for ref in $(references_in "$file"); do
    plugin="${ref%%:*}"
    skill="${ref#*:}"
    source_dir="$(jq -r --arg p "$plugin" '.plugins[] | select(.name == $p) | .source' "$MARKETPLACE")"
    skill_file="$ROOT/$source_dir/skills/$skill/SKILL.md"
    if [ -n "$source_dir" ] && [ -f "$skill_file" ] && [ "$(field "$skill_file" name)" = "$skill" ]; then
      ok "$name: skill reference $ref resolves"
    else
      ko "$name: skill reference $ref does not resolve"
    fi
  done
}

if [ $# -gt 0 ]; then
  agents="$1"
else
  agents="software-engineer code-reviewer"
fi

for a in $agents; do check_agent "$a"; done

# Run once: the manifest dependencies against the agents and the marketplace.
# Dependencies are exactly the plugins of the preloaded skills; the plugins of
# on-demand skills are recommended, not required.
MANIFEST="$PLUGIN/.claude-plugin/plugin.json"
if [ ! -f "$MANIFEST" ]; then
  ko "manifest: plugin.json is missing"
elif ! jq -e . "$MANIFEST" >/dev/null 2>&1; then
  ko "manifest: plugin.json is not valid JSON"
else
  declared="$(jq -r '(.dependencies // [])[] | if type == "string" then . else .name end' "$MANIFEST" | sort -u)"

  missing=""
  for a in $agents; do
    [ -f "$PLUGIN/agents/$a.md" ] || continue
    for dep in $(preloaded_plugins "$PLUGIN/agents/$a.md"); do
      printf '%s\n' "$declared" | has_item "$dep" || missing="$missing $dep"
    done
  done
  missing="$(printf '%s\n' $missing | sort -u | tr '\n' ' ')"
  if [ -z "${missing# }" ]; then
    ok "manifest declares every preloaded plugin as a dependency"
  else
    ko "manifest declares every preloaded plugin as a dependency (missing: ${missing% })"
  fi

  unknown=""
  for dep in $declared; do
    jq -e --arg p "$dep" '.plugins[] | select(.name == $p)' "$MARKETPLACE" >/dev/null 2>&1 || unknown="$unknown $dep"
  done
  if [ -z "$unknown" ]; then
    ok "every declared dependency is in the marketplace"
  else
    ko "every declared dependency is in the marketplace (unknown:$unknown)"
  fi

  if [ -f "$PLUGIN/agents/software-engineer.md" ] && [ -f "$PLUGIN/agents/code-reviewer.md" ]; then
    used="$(for a in software-engineer code-reviewer; do preloaded_plugins "$PLUGIN/agents/$a.md"; done | sort -u)"
    unused=""
    for dep in $declared; do
      printf '%s\n' "$used" | has_item "$dep" || unused="$unused $dep"
    done
    if [ -z "$unused" ]; then
      ok "every declared dependency is referenced by an agent"
    else
      ko "every declared dependency is referenced by an agent (unreferenced:$unused)"
    fi
  fi
fi
printf '\n%s passed, %s failed\n' "$pass" "$fail"
[ "$fail" -eq 0 ]
