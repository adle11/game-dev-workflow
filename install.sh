#!/usr/bin/env bash
# Installs the game-dev-workflow skill into one or more coding agents.
#
# - Links skills/game-dev-workflow into each chosen agent's skills directory
#   (a symlink; a junction under Git Bash on Windows), so `git pull` updates every
#   agent. Falls back to a copy if no link can be created; re-run after updates then.
# - Sets GAME_DEV_WORKFLOW_HOME (shell profile on macOS/Linux, user environment on
#   Windows).
# - Creates profile.md from the template if missing, and records the chosen agents.
# Agents are discovered from adapters/<agent>/adapter.conf.
# Compatible with bash 3.2 (macOS default).

set -euo pipefail

usage() {
    cat <<'EOF'
Usage: ./install.sh [options]
  --agents a,b     Adapter folder names to install for (default: ask)
  --with-extras    Also install optional extras (e.g. commands) from the adapters
  --dry-run        Show what would be done; change nothing
  --no-env         Do not set GAME_DEV_WORKFLOW_HOME
  --home DIR       Use DIR instead of the home directory (for testing)
  -h, --help       Show this help
EOF
}

ROOT=$(cd "$(dirname "$0")" && pwd -P)
SKILL=game-dev-workflow
SKILL_SRC="$ROOT/skills/$SKILL"
ADAPTERS_DIR="$ROOT/adapters"
MARKER=.game-dev-workflow-copy

AGENTS=""
WITH_EXTRAS=0
DRY=0
NO_ENV=0
HOME_DIR="$HOME"

while [ $# -gt 0 ]; do
    case "$1" in
        --agents)      AGENTS="${2:-}"; shift 2 ;;
        --agents=*)    AGENTS="${1#*=}"; shift ;;
        --with-extras) WITH_EXTRAS=1; shift ;;
        --dry-run)     DRY=1; shift ;;
        --no-env)      NO_ENV=1; shift ;;
        --home)        HOME_DIR="${2:-}"; shift 2 ;;
        --home=*)      HOME_DIR="${1#*=}"; shift ;;
        -h|--help)     usage; exit 0 ;;
        *)             echo "Unknown option: $1" >&2; usage >&2; exit 2 ;;
    esac
done

case "$(uname -s)" in
    MINGW*|MSYS*|CYGWIN*) OS=windows; OS_KEY=WINDOWS ;;
    Darwin)               OS=macos;   OS_KEY=MACOS ;;
    *)                    OS=linux;   OS_KEY=LINUX ;;
esac

warn() { echo "WARNING: $*" >&2; }

# run <description> <command...>
run() {
    local desc=$1; shift
    if [ "$DRY" -eq 1 ]; then echo "[dry-run] $desc"; else echo "$desc"; "$@"; fi
}

# conf_all <file> <key>: every value for key, one per line
conf_all() {
    tr -d '\r' < "$1" | sed -n "s/^[[:space:]]*$2[[:space:]]*=[[:space:]]*//p" \
        | sed 's/[[:space:]]*$//; s/^"//; s/"$//'
}
# conf_get <file> <key>: first value for key
conf_get() { conf_all "$1" "$2" | head -n 1; }

expand_home() {
    case "$1" in
        "~")   echo "$HOME_DIR" ;;
        "~/"*) echo "$HOME_DIR/${1:2}" ;;
        *)     echo "$1" ;;
    esac
}

make_link() { # src dst
    if [ "$OS" = windows ]; then
        # MSYS_NO_PATHCONV stops Git Bash from rewriting /c and /J into paths.
        MSYS_NO_PATHCONV=1 cmd /c mklink /J "$(cygpath -w "$2")" "$(cygpath -w "$1")" > /dev/null 2>&1
    else
        ln -s "$1" "$2" 2> /dev/null
    fi
}

install_skill_dir() { # src dst
    local src=$1 dst=$2
    if [ -e "$dst" ] || [ -L "$dst" ]; then
        if [ -e "$dst/SKILL.md" ] && [ "$dst/SKILL.md" -ef "$src/SKILL.md" ]; then
            echo "  already linked: $dst"
            return 0
        fi
        if [ -f "$dst/$MARKER" ] && [ ! -L "$dst" ]; then
            run "  removing previous copy: $dst" rm -rf "$dst"
        else
            warn "SKIPPED: $dst exists and is not this repository's skill. Move it away and re-run."
            return 0
        fi
    fi
    local parent
    parent=$(dirname "$dst")
    [ -d "$parent" ] || run "  creating $parent" mkdir -p "$parent"
    if [ "$DRY" -eq 1 ]; then echo "[dry-run]   link $dst -> $src"; return 0; fi
    if make_link "$src" "$dst"; then
        echo "  linked: $dst -> $src"
    else
        cp -R "$src" "$dst"
        : > "$dst/$MARKER"
        warn "Could not create a link; copied instead. Re-run this script after every update."
    fi
}

install_extra() { # adapter_dir spec
    local adir=$1 spec=$2 s t
    case "$spec" in *" -> "*) ;; *) warn "Ignoring malformed EXTRA: $spec"; return 0 ;; esac
    s="$adir/${spec%% -> *}"
    t=$(expand_home "${spec#* -> }")
    if [ ! -f "$s" ]; then warn "EXTRA source missing: $s"; return 0; fi
    if [ -e "$t" ]; then
        if cmp -s "$s" "$t"; then echo "  extra up to date: $t"
        else warn "SKIPPED: $t differs from ${spec%% -> *}; delete it to reinstall."; fi
        return 0
    fi
    run "  creating $(dirname "$t")" mkdir -p "$(dirname "$t")"
    run "  copying extra: $t" cp "$s" "$t"
}

# --- Discover adapters -------------------------------------------------------

AVAILABLE=""
for d in "$ADAPTERS_DIR"/*/; do
    [ -f "$d/adapter.conf" ] && AVAILABLE="$AVAILABLE $(basename "$d")"
done
AVAILABLE=${AVAILABLE# }
[ -n "$AVAILABLE" ] || { echo "No adapters found in $ADAPTERS_DIR." >&2; exit 1; }

# --- Choose agents -----------------------------------------------------------

if [ -z "$AGENTS" ]; then
    if [ ! -t 0 ]; then echo "No terminal to ask; pass --agents." >&2; exit 2; fi
    echo "Agents with an adapter:"
    i=1
    for a in $AVAILABLE; do
        echo "  $i) $a ($(conf_get "$ADAPTERS_DIR/$a/adapter.conf" NAME))"
        i=$((i + 1))
    done
    printf "Install for which agents? Numbers or names, comma-separated, or 'all': "
    read -r answer
    if [ "$answer" = all ]; then
        AGENTS=$(echo "$AVAILABLE" | tr ' ' ',')
    else
        AGENTS=""
        for item in $(echo "$answer" | tr ',' ' '); do
            case "$item" in
                ''|*[!0-9]*) AGENTS="$AGENTS,$item" ;;
                *) AGENTS="$AGENTS,$(echo "$AVAILABLE" | tr ' ' '\n' | sed -n "${item}p")" ;;
            esac
        done
        AGENTS=${AGENTS#,}
    fi
fi

SELECTED=""
for a in $(echo "$AGENTS" | tr ',' ' '); do
    case " $AVAILABLE " in
        *" $a "*) SELECTED="$SELECTED $a" ;;
        *) echo "Unknown agent '$a'. Available: $AVAILABLE" >&2; exit 2 ;;
    esac
done
SELECTED=${SELECTED# }
[ -n "$SELECTED" ] || { echo "No agents selected." >&2; exit 2; }

# --- Install -----------------------------------------------------------------

echo "Framework: $ROOT"
for a in $SELECTED; do
    conf="$ADAPTERS_DIR/$a/adapter.conf"
    echo ""
    echo "$(conf_get "$conf" NAME) ($a)"
    skills_dir=$(conf_get "$conf" "SKILLS_DIR_$OS_KEY")
    [ -n "$skills_dir" ] || skills_dir=$(conf_get "$conf" SKILLS_DIR)
    if [ -z "$skills_dir" ]; then
        warn "No SKILLS_DIR in adapter '$a': nothing to link (AGENTS.md points agents to SKILL.md)."
    else
        install_skill_dir "$SKILL_SRC" "$(expand_home "$skills_dir")/$SKILL"
    fi

    extras=$(conf_all "$conf" EXTRA)
    if [ -n "$extras" ]; then
        if [ "$WITH_EXTRAS" -eq 1 ]; then
            while IFS= read -r spec; do
                [ -n "$spec" ] && install_extra "$ADAPTERS_DIR/$a" "$spec"
            done <<< "$extras"
        else
            echo "  $(echo "$extras" | grep -c .) optional extra(s) available; re-run with --with-extras to install."
        fi
    fi
done

# --- Environment variable ----------------------------------------------------

echo ""
if [ "$NO_ENV" -eq 1 ]; then
    echo "Skipping GAME_DEV_WORKFLOW_HOME (--no-env)."
elif [ "$OS" = windows ]; then
    winroot=$(cygpath -w "$ROOT")
    run "Setting user environment variable GAME_DEV_WORKFLOW_HOME = $winroot" \
        setx GAME_DEV_WORKFLOW_HOME "$winroot"
else
    case "${SHELL:-}" in
        */zsh)  rc="$HOME_DIR/.zshrc" ;;
        */bash) if [ "$OS" = macos ]; then rc="$HOME_DIR/.bash_profile"; else rc="$HOME_DIR/.bashrc"; fi ;;
        *)      rc="$HOME_DIR/.profile" ;;
    esac
    line="export GAME_DEV_WORKFLOW_HOME=\"$ROOT\""
    if [ -f "$rc" ] && grep -qxF "$line" "$rc"; then
        echo "GAME_DEV_WORKFLOW_HOME already set in $rc"
    elif [ -f "$rc" ] && grep -q '^export GAME_DEV_WORKFLOW_HOME=' "$rc"; then
        if [ "$DRY" -eq 1 ]; then echo "[dry-run] Updating GAME_DEV_WORKFLOW_HOME in $rc"
        else
            echo "Updating GAME_DEV_WORKFLOW_HOME in $rc"
            tmp="$rc.game-dev-workflow.tmp"
            grep -v '^export GAME_DEV_WORKFLOW_HOME=' "$rc" > "$tmp" || true
            echo "$line" >> "$tmp"
            mv "$tmp" "$rc"
        fi
    else
        if [ "$DRY" -eq 1 ]; then echo "[dry-run] Adding GAME_DEV_WORKFLOW_HOME to $rc"
        else
            echo "Adding GAME_DEV_WORKFLOW_HOME to $rc"
            printf '\n# game-dev-workflow\n%s\n' "$line" >> "$rc"
        fi
    fi
fi

# --- Profile -----------------------------------------------------------------

PROFILE="$ROOT/profile.md"
TEMPLATE="$SKILL_SRC/assets/templates/profile.md"
[ -f "$PROFILE" ] || run "Creating profile.md from the template (edit it by hand afterwards)" cp "$TEMPLATE" "$PROFILE"
read_from="$PROFILE"; [ -f "$read_from" ] || read_from="$TEMPLATE"

if ! tr -d '\r' < "$read_from" | grep -q '^- Agents:'; then
    warn "No '- Agents:' line in profile.md; add the agents by hand: $SELECTED"
else
    existing=$(tr -d '\r' < "$read_from" | sed -n 's/^- Agents:[[:space:]]*//p' | head -n 1)
    merged=""
    for a in $(echo "$existing" | tr ',' ' ') $SELECTED; do
        case ",$merged," in *",$a,"*) ;; *) merged="$merged,$a" ;; esac
    done
    merged=$(echo "${merged#,}" | sed 's/,/, /g')
    if [ "$merged" = "$existing" ]; then
        echo "Profile already lists: $merged"
    elif [ "$DRY" -eq 1 ]; then
        echo "[dry-run] Recording agents in profile.md: $merged"
    else
        echo "Recording agents in profile.md: $merged"
        tmp="$PROFILE.tmp"
        tr -d '\r' < "$PROFILE" | awk -v new="- Agents: $merged" \
            '/^- Agents:/ && !done { print new; done = 1; next } { print }' > "$tmp"
        mv "$tmp" "$PROFILE"
    fi
fi

# --- Done --------------------------------------------------------------------

echo ""
if [ "$DRY" -eq 1 ]; then
    echo "Dry run: nothing was changed."
else
    echo "Done. Next steps:"
    echo "  1. Open a new terminal (and restart editors) so they see GAME_DEV_WORKFLOW_HOME."
    echo "  2. Review profile.md."
    echo "  3. In your agent, say: 'Start a new game using the game-dev-workflow skill.'"
fi
