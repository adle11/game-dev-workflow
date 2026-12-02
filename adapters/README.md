# Adapters

The skill in `skills/game-dev-workflow/` is agent-agnostic. An adapter holds everything that is specific to one agent. The install script reads this folder to find out which agents it can install for; it has no agent list of its own.

## What an adapter provides

One folder per agent, `adapters/<agent>/`, containing:

| File | Required | Content |
|---|---|---|
| `README.md` | yes | Whether the agent supports Agent Skills, where it looks for them, a link to the agent's docs, and the date that was checked. |
| `adapter.json` | yes | Machine-readable settings for the install script: the agent's display name, its skills directory per OS, and its per-game pointer file (if any). |
| Pointer file template | if needed | Only for agents that do not read `AGENTS.md` natively. Example: `CLAUDE.md` containing `@AGENTS.md`. |
| Extras | no | Slash commands, hooks, or other conveniences. The workflow must never depend on them: everything must also work by asking in plain language. |

An agent **without** Agent Skills support needs only the pointer file (or nothing, if it reads `AGENTS.md`). Each game's `AGENTS.md` tells the agent to read `SKILL.md` directly through `GAME_DEV_WORKFLOW_HOME`.

## Adding an agent

1. Create `adapters/<agent>/` with the files above. Check paths against the agent's current documentation and record the date in the README.
2. Run the install script and choose the new agent.
3. Run the scenarios in `tests/trigger-scenarios.md` in that agent. The adapter is done when they pass.
4. Do not change anything in `skills/` to make an agent work. If that seems necessary, open an issue describing the problem instead; the skill must stay agent-neutral (`tests/check-portability` enforces this).

## Available adapters

| Agent | Folder |
|---|---|
| Claude Code | `claude-code/` (to be built) |
