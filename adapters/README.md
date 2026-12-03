# Adapters

The skill in `skills/game-dev-workflow/` is agent-agnostic. An adapter holds everything that is specific to one agent. The install script reads this folder to find out which agents it can install for; it has no agent list of its own.

## What an adapter provides

One folder per agent, `adapters/<agent>/`, containing:

| File | Required | Content |
|---|---|---|
| `README.md` | yes | Whether the agent supports Agent Skills, where it looks for them, a link to the agent's docs, and the date that was checked. |
| `adapter.conf` | yes | Settings read by the install scripts and by the skill (format below). |
| Extras | no | Commands or other conveniences, listed as `EXTRA` in `adapter.conf`. The workflow must never depend on them: everything must also work by asking in plain language. |

### `adapter.conf`

Plain `KEY=VALUE` lines (so both install scripts can read it without extra tools);
`#` starts a comment; paths may start with `~`.

| Key | Required | Meaning |
|---|---|---|
| `NAME` | yes | Display name. |
| `DOCS` | yes | Link to the agent's documentation on skills. |
| `CHECKED` | yes | Date the paths were checked against the docs, or `unverified`. |
| `SKILLS_DIR` | if the agent supports skills | Directory for personal skills. Per-OS overrides: `SKILLS_DIR_WINDOWS`, `SKILLS_DIR_MACOS`, `SKILLS_DIR_LINUX`. |
| `POINTER_FILE` | if the agent does not read `AGENTS.md` | File name created in each new game, e.g. a file the agent loads at startup. |
| `POINTER_CONTENT` | with `POINTER_FILE` | Its single-line content, typically an import or reference to `AGENTS.md`. |
| `EXTRA` | no, may repeat | `<file in the adapter folder> -> <target path>`, installed with `-WithExtras` / `--with-extras`. |

An agent **without** Agent Skills support needs only the pointer file (or nothing, if it reads `AGENTS.md`). Each game's `AGENTS.md` tells the agent to read `SKILL.md` directly through `GAME_DEV_WORKFLOW_HOME`.

## Adding an agent

1. Create `adapters/<agent>/` with the files above. Check paths against the agent's current documentation and record the date in the README.
2. Run the install script and choose the new agent.
3. Run the scenarios in `tests/trigger-scenarios.md` in that agent. The adapter is done when they pass.
4. Do not change anything in `skills/` to make an agent work. If that seems necessary, open an issue describing the problem instead; the skill must stay agent-neutral (`tests/check-portability` enforces this).

## Available adapters

| Agent | Folder |
|---|---|
| Claude Code | `claude-code/` |
