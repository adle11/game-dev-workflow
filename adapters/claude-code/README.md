# Claude Code adapter

| | |
|---|---|
| Agent Skills support | Yes: personal skills in `~/.claude/skills/<name>/SKILL.md` |
| Reads `AGENTS.md` natively | No: each game gets a `CLAUDE.md` pointer containing `@AGENTS.md` (an import) |
| Docs | https://code.claude.com/docs/en/skills |
| Checked | Not yet verified against the current docs (see `CHECKED` in `adapter.conf`) |

## What gets installed

| Item | Where | When |
|---|---|---|
| The skill (link or copy) | `~/.claude/skills/game-dev-workflow` | always |
| `/new-game` command | `~/.claude/commands/new-game.md` | with `-WithExtras` / `--with-extras` |
| `/end-session` command | `~/.claude/commands/end-session.md` | with `-WithExtras` / `--with-extras` |

The skill itself can also be invoked directly as `/game-dev-workflow`. The commands
are conveniences only: everything works by asking in plain language.

## Per-game pointer

When the skill scaffolds a new game, it creates `CLAUDE.md` with the single line
`@AGENTS.md`, so Claude Code loads the game's `AGENTS.md` at every session start.

If Claude Code gains native `AGENTS.md` support, remove `POINTER_FILE` and
`POINTER_CONTENT` from `adapter.conf` to avoid loading the file twice.

## Verifying

After installing, run the scenarios in `tests/trigger-scenarios.md` in Claude Code.
Once the paths above are confirmed against the docs, set `CHECKED` in `adapter.conf`
to the date.
