#!/usr/bin/env bash
# Checks that the skill stays agent-neutral and impersonal, and follows the Agent
# Skills basics. Exit code 0 = clean, 1 = findings.
#
# Scans skills/game-dev-workflow for:
#   - agent product names and agent-specific file names
#   - agent tool names (in backticks, or "<Name> tool")
#   - absolute paths
#   - personal terms: git user.name / user.email, plus tests/personal-terms.txt
#     (one term per line, gitignored)
# and checks SKILL.md: name matches the folder, description 1-1024 characters,
# at most 150 lines, and every referenced references/ or assets/ file exists.
#
# To allow a legitimate match (e.g. "mouse cursor"), put "portability-ignore" on the
# same line, e.g. in an HTML comment.

set -uo pipefail

ROOT=$(cd "$(dirname "$0")/.." && pwd -P)
SKILL_NAME=game-dev-workflow
SKILL_DIR="$ROOT/skills/$SKILL_NAME"
FAIL=0

# check <label> <grep flags> <pattern>
# A grep error (exit code 2 or more) counts as a failure, never as "no match".
check() {
    local label=$1 flags=$2 pattern=$3 out rc
    # shellcheck disable=SC2086
    out=$(grep -rnE $flags -e "$pattern" "$SKILL_DIR" 2>&1)
    rc=$?
    if [ "$rc" -ge 2 ]; then
        echo "[$label] grep failed (exit $rc) for pattern: $pattern"
        FAIL=1
        return
    fi
    out=$(echo "$out" | grep -v 'portability-ignore' || true)
    if [ -n "$out" ]; then
        echo "[$label]"
        echo "$out" | sed "s|^$ROOT/||; s/^/  /"
        FAIL=1
    fi
}

# --- Content checks ----------------------------------------------------------

check "agent product name" "-iw" \
    'claude|codex|gemini|copilot|windsurf|chatgpt|openai|anthropic|aider|cline'
check "agent product name" "-w" 'Cursor'
check "agent-specific file" "-i" \
    'CLAUDE\.md|GEMINI\.md|\.cursorrules|copilot-instructions\.md|\.windsurfrules'
check "agent tool name" "" \
    '`(Bash|Read|Write|Edit|MultiEdit|Grep|Glob|WebFetch|WebSearch|TodoWrite|NotebookEdit|apply_patch)`|(Bash|Read|Write|Edit|Grep|Glob|WebFetch|WebSearch|TodoWrite) tool'
check "absolute path" "" '(^|[^A-Za-z])[A-Za-z]:[\\/]|/Users/|/home/'

# Personal terms
TERMS=""
for key in user.name user.email; do
    v=$(git -C "$ROOT" config "$key" 2> /dev/null || true)
    [ -n "$v" ] && TERMS="$TERMS$v"$'\n'
done
if [ -f "$ROOT/tests/personal-terms.txt" ]; then
    TERMS="$TERMS$(tr -d '\r' < "$ROOT/tests/personal-terms.txt" | grep -v '^[[:space:]]*#')"$'\n'
fi
while IFS= read -r term; do
    term=$(echo "$term" | sed 's/^[[:space:]]*//; s/[[:space:]]*$//')
    [ ${#term} -ge 3 ] || continue
    # Escaped and matched as a regex: some grep builds crash on -i combined with -F.
    escaped=$(printf '%s' "$term" | sed 's/[][\.*^$+?(){}|/]/\\&/g')
    check "personal term: $term" "-i" "$escaped"
done <<< "$TERMS"

# --- SKILL.md checks ---------------------------------------------------------

SKILL_MD="$SKILL_DIR/SKILL.md"
if [ ! -f "$SKILL_MD" ]; then
    echo "[skill] SKILL.md missing"
    FAIL=1
else
    front=$(tr -d '\r' < "$SKILL_MD" | awk 'NR == 1 && $0 == "---" { inside = 1; next } inside && $0 == "---" { exit } inside { print }')
    name=$(echo "$front" | sed -n 's/^name:[[:space:]]*//p')
    desc=$(echo "$front" | sed -n 's/^description:[[:space:]]*//p')
    lines=$(wc -l < "$SKILL_MD" | tr -d ' ')
    if [ "$name" != "$SKILL_NAME" ]; then
        echo "[skill] frontmatter name '$name' does not match folder '$SKILL_NAME'"; FAIL=1
    fi
    if [ -z "$desc" ] || [ ${#desc} -gt 1024 ]; then
        echo "[skill] description must be 1-1024 characters (is ${#desc})"; FAIL=1
    fi
    if [ "$lines" -gt 150 ]; then
        echo "[skill] SKILL.md has $lines lines (limit 150)"; FAIL=1
    fi
fi

# Referenced files exist
missing=$(grep -rhoE '(references|assets/templates)/[A-Za-z0-9._-]+\.md' "$SKILL_DIR" | sort -u |
    while read -r ref; do [ -f "$SKILL_DIR/$ref" ] || echo "  $ref"; done)
if [ -n "$missing" ]; then
    echo "[skill] referenced files missing:"
    echo "$missing"
    FAIL=1
fi

# --- Result ------------------------------------------------------------------

if [ "$FAIL" -eq 0 ]; then
    echo "Portability check passed."
else
    echo ""
    echo "Portability check FAILED."
fi
exit "$FAIL"
