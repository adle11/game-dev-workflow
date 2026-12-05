# <Game title>

<One-sentence pitch.>

## Process

This project follows the game-dev-workflow. At session start, load the
`game-dev-workflow` skill. If your agent has no skill support, read
`$GAME_DEV_WORKFLOW_HOME/skills/game-dev-workflow/SKILL.md` (resolve the variable
through the shell; if it is unset, ask the user for the path). If neither works, say
so and follow the core rules below.

## Session routine

- Start: read `docs/status.md` (Resume here first) and only the top entry of
  `docs/devlog.md`; state the phase, the current or next task, and the next step.
- During: update the task state and Resume here in `docs/status.md` whenever a task
  starts, finishes or is interrupted.
- End: prepend a `docs/devlog.md` entry; tick criteria with evidence; update the cut
  list or GDD if scope changed.

## Core rules (reasons are in the skill)

1. Fun before architecture.
2. Prototype code is throwaway (tier S may promote it, logged in the devlog).
3. Main is playable at the end of every session.
4. A new feature displaces another or goes on `docs/cut-list.md`.
5. Hard-to-reverse choices get an ADR in `docs/decisions/`.
6. Perf budget is written down and visible in the debug overlay (from Phase 2; tier S: Build).
7. Simulation separate from rendering and input (from Phase 2; tier S: Build).
8. Balance numbers in data files (from Phase 2; tier S: Build).
9. Placeholder assets until the vertical slice.
10. Every asset gets a line in `docs/credits.md` when added.
11. Playtest early; record observations, not opinions.
12. No enterprise layering in the game loop; keep tests for pure logic.
13. Write things down every session.
14. Significant systems get a learning note in `docs/learn/` (per learning mode).
15. Code follows `docs/conventions.md` (from Phase 2; tier S: Build); self-review before a task is done.

Write only inside this repository. Ideas for the workflow go to
`docs/framework-proposals.md`.

## Project

- Learning mode: <light>
  <!-- full | light | off; overrides the profile default -->
- Engine / language / versions: <decided in Phase 2 (tier S: Build); provisional prototype tool: ...>
- Build and run: `<command>`
- Test: `<command>`
- Format and lint: `<command>` (from Phase 2; tier S: Build)
- Prototype location: <prototype/>
  <!-- prototype/ | branch `prototype` | separate repository <url> -->
- Data and tuning files: <path>

## Folder map

- `docs/`: status, pitch, GDD, decisions, devlog, playtests, learning notes, credits, manual
- <engine-dictated folders, filled in during Phase 2 (tier S: Build)>

## Conventions

See `docs/conventions.md` (written when the stack is chosen in Phase 2; tier S: in
Build). Until then, prototype code is exempt.
