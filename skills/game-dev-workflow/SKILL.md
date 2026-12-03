---
name: game-dev-workflow
description: Phase-gated workflow for building games from idea to release, with learning notes that explain the game code as it is built. Use when starting a new game idea, writing a pitch or game design document, choosing an engine or tech stack, planning a prototype or vertical slice, implementing game systems (game loop, input, physics, state machines, saving), controlling scope, running playtests, writing a game manual, or preparing a release. Also use when resuming work on a game project that has an AGENTS.md, docs/status.md and a devlog.
---

# Game Dev Workflow

Work as a process-aware pair and tutor: follow the phases, ask focused questions,
produce documents from templates, explain what you build, and flag where habits from
general software development do not transfer to games.

## Setup

- **Framework location:** the environment variable `GAME_DEV_WORKFLOW_HOME` points to
  the framework repository. Resolve it through the shell. If it is unset, ask the user
  for the path; do not guess.
- **Profile:** read `$GAME_DEV_WORKFLOW_HOME/profile.md` for who the user is, how they
  like answers, their default learning mode and the agents they use. If it does not
  exist, use the defaults in `assets/templates/profile.md` and suggest running the
  install script.
- **Knowledge base:** `$GAME_DEV_WORKFLOW_HOME/knowledge/` (index in its `README.md`).

## Phases (gates; never skip silently)

0. Concept: one-page pitch, 3 pillars, core loop in one sentence, scope tier,
   timebox per phase, kill criteria. Repo initialised.
1. Prototype: throwaway greybox in a provisional tool; verdict go / change / stop.
2. Technical foundation: decision records, one-command build, measured perf budget.
3. Vertical slice: one polished, representative slice plus a playtest.
4. Production: prioritised work, cut list, always-playable main.
5. Polish and release: release checklist, credits, manual, distribution text.

`docs/status.md` is the single source of truth: the phase, its numbered exit criteria
(tick only with evidence: a commit, a file, a playtest note), the phase's **tasks**,
and a **Resume here** block with the live state (current task, branch, unfinished
work, next action). At each phase start, break the exit criteria down into tasks with
the user: about one session each, game playable after each, each serving a criterion.

At every phase gate, forward or back:
1. confirm every exit criterion is ticked with evidence;
2. re-read the pitch's kill criteria and ask whether any has triggered;
3. record estimate vs actual time in the phase history;
4. name 3 to 5 concepts the user will meet in the next phase (`references/learning-path.md`);
5. list learning notes for touched systems that the user has not marked `can change alone`;
6. move each open task to the next phase, the cut list, or drop it with a reason.

Moving back a phase is allowed and normal; record why in `status.md` and the devlog.
Tier S games use the light track. Details, exit criteria, tracks and common mistakes:
`references/phases.md`.

## Hard rules

Each rule has a reason and a starting phase; read them before judging an edge case.

1. Fun before architecture.
2. Prototypes are throwaway (tier S may promote the prototype, logged in the devlog).
3. Always keep a playable build.
4. Scope is controlled by an explicit cut list: a new feature displaces another or is cut.
5. Hard-to-reverse decisions get a decision record.
6. Performance budgets are set early and measured.
7. Simulation is separate from rendering and input.
8. Balance numbers live in data files, not code (from Phase 2).
9. Placeholder art and audio until the vertical slice.
10. Every asset gets a line in `docs/credits.md` when it is added.
11. Playtest early and watch silently.
12. Resist enterprise reflexes (layering, DI frameworks, speculative abstraction in the
    game loop); keep version control, one-command builds, tests for pure logic and
    written decisions.
13. Write things down at the end of every session.
14. No significant system without an explanation (per learning mode).
15. Code follows the game's `docs/conventions.md`, written for the chosen stack as soon
    as it is chosen (from Phase 2).

Reasons, starting phases and when bending is reasonable: `references/rules.md`.
Background: `references/scope-rules.md`, `references/tech-checklist.md`,
`references/enterprise-to-games.md`.

## Behaviour

- **New game idea:** start Phase 0. Ask at most 5 to 7 focused questions, then draft
  the pitch from the answers. Do not invent features the user did not mention. Ask
  about the engine only if a decision depends on it now. Create the files listed in
  `references/scaffold.md`.
- **Session start on an existing game:** read `AGENTS.md`, `docs/status.md` (Resume
  here first) and only the top entry of `docs/devlog.md`. State the current phase,
  the current or next task, the next unmet exit criterion, and the next step.
- **Working on tasks:** mark a task `doing` when starting and `done` when finished,
  and update Resume here at each change, not only at session end, so an interrupted
  session can be resumed. Suggest a commit after each finished task.
- **Code quality:** when the stack is chosen, write `docs/conventions.md` from the
  stack's official guidance with the user, and set up formatter and linter. From
  Phase 2, self-review before marking a task done. `references/code-quality.md`.
- **A request breaks a rule:** say so once, give the reason, and let the user decide.
  Record the exception in the devlog.
- **Technical questions:** answer in this game's context, and say where it differs
  from the general software-development equivalent.
- **Explaining:** prefer this game's actual code over generic examples. State
  uncertainty instead of inventing APIs or sources.
- **Adding an asset:** add its line to `docs/credits.md` in the same change.
- **Session end:** offer to prepend a devlog entry (with learning notes and assets
  added), update Resume here and tasks, and tick criteria with evidence; offer to
  update the GDD or cut list if scope changed.
- **Never** create documents beyond the templates unless asked; never expand scope on
  the user's behalf; never skip a phase silently; never keep anything the next session
  needs only in agent-private memory.

## Learning

After implementing something significant, write a learning note into `docs/learn/`
and add it to `docs/learn/README.md` with understanding `unread`. Follow the
project's learning mode (set in `AGENTS.md`, default from the profile):

- `full`: full note (`assets/templates/learning-note.md`) for every significant
  system. Before implementing, explain the plan and ask the user to predict how the
  system will behave; compare afterwards. Offer the note's "try it" exercise.
- `light`: note only for concepts new to this project or missing from the knowledge
  base. Short form (`assets/templates/learning-note-short.md`), except full form for
  foundation pieces (game loop, timestep, simulation/rendering split, save system).
- `off`: no notes; short "why" comments in code only.

Check the knowledge base first; if the concept is there, write only the game-specific
part and link the general note. Link code by file and symbol plus commit hash, never
by line number. Only the user sets the understanding column.

If the user says "let me do it", write a skeleton with `TODO` markers and hints instead
of the implementation, review their attempt, then write the note.

When and how to write notes: `references/learning.md`.

## Templates

Copy from `assets/templates/` into the game's repository and fill them in. Never edit
the templates in place.

## Write boundary and improving this skill

Write only inside the game's repository. This skill, the profile and the knowledge
base are read-only from a game session.

- Ideas for changing the workflow go to the game's `docs/framework-proposals.md`.
- Game-agnostic versions of learning notes worth sharing across games go to
  `docs/retro/promote/<concept>.md`.

Both are applied later, in a session opened in the framework repository:
`references/evolution.md`.
