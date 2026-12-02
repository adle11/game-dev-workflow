# Changelog

## Concept v3.1

1. **Agents.** Only Claude Code is used and tested now; the design stays agent-agnostic. Only the Claude Code adapter is built. `adapters/README.md` defines what an adapter provides, and the install script reads adapters instead of hard-coding agents.
2. **Publishable.** The profile moved out of the skill to `profile.md` in the repo root; the skill ships a neutral profile template whose values are the defaults.
3. **Portability guard.** `tests/check-portability` scans the skill for product names, tool names, absolute paths and personal details. A smoke test checks the "no skill support" path using only `AGENTS.md`.
4. **New section 16:** checklist for publishing the repo (licence, profile, knowledge base, README).

## Concept v3

1. **Naming.** Framework repo and skill are both `game-dev-workflow`; the skill lives at `skills/game-dev-workflow/` (folder name equals the skill `name`, room for engine add-on skills).
2. **Write boundary.** The installed skill and the knowledge base are read-only from game sessions. `knowledge/` moved out of the skill to the framework repo root. Framework ideas go to the game's `docs/framework-proposals.md` and `docs/retro/promote/`, and are applied in a framework-repo session (`references/evolution.md`). Framework location via `GAME_DEV_WORKFLOW_HOME`.
3. **Loading.** `AGENTS.md` gets a process line for every agent plus a core rules block, so the essentials hold even if the skill is not loaded. No absolute paths in `AGENTS.md`.
4. **Status file.** `docs/status.md` is the single source of truth for phase, exit-criteria checklist (ticked with evidence) and phase history (estimate vs actual).
5. **Gates.** Defined gate checks, including re-checking kill criteria; moving back a phase is allowed and recorded.
6. **Tracks by tier.** Tier S gets a light track (merged Build phase, engine ADR only, prototype may be promoted, short retro).
7. **Assets.** New rule 10 and `credits.md` for asset sources and licences; checked in the release checklist.
8. **Learning.** Short note form for light mode; code links by file + symbol + commit instead of line numbers; `prototype-final` tag; understanding column in the learn index, set by me only; predict-before-implement in full mode; `knowledge-note.md` template.
9. **Smaller fixes.** Devlog is prepend-only and only its top entry is read; engine-dictated code layout; prototype may live on a branch or in a separate repo; pointer files driven by the agent list in the profile; trigger scenarios in `tests/`; revision notes moved here.

## Concept v2

1. **Agent-agnostic.** Built on the open Agent Skills format (`SKILL.md` + `references/` + `assets/`). The per-game instructions file is `AGENTS.md`, and agent-specific files (`CLAUDE.md`, `GEMINI.md`, ...) are thin pointers to it. Personal preferences move out of agent memory into a portable profile file. Anything specific to one agent (slash commands, hooks) goes in optional `adapters/`.
2. **Learning layer.** New: learning notes written alongside the code, a per-game `docs/learn/` folder, a cross-project knowledge base, a learning path per phase, and a learning-mode setting.
3. **Fixes from review:**
   - Version control starts in Phase 0/1, not Phase 2 (prototypes are worth versioning, and the "always playable" rule needs history).
   - Phase 1 needs a tool to prototype in, so a *provisional* engine pick happens there. Phase 2 confirms it in an ADR, using what the prototype showed.
   - Rule 8 (balance in data files) and rule 3 (always playable) apply from Phase 2 and Phase 1 respectively. Rules now say which phase they start in.
   - Tests for pure logic (rules, maths, save/load) are named explicitly, so that "resist enterprise reflexes" does not end up meaning "no tests".
   - Added the framework repo layout and install/update steps that work for any agent.
   - Phase 2 exit criteria now include a debug overlay and a basic profiler check, because a performance budget nobody can measure does not help.

## Concept v1

Initial draft.
