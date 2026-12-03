# Code quality

Concrete coding standards depend on the technology stack, so they are not defined in
this skill. Each game gets its own `docs/conventions.md`, written when the stack is
chosen and based on that stack's official guidance. This file covers what is the same
for every stack: when the conventions are written, what they contain, the quality bar
per phase, and the self-review before a task is done.

## Contents

1. Quality bar per phase
2. Writing `docs/conventions.md`
3. Principles that hold for every stack
4. Self-review before a task is done
5. Keeping the conventions current

---

## 1. Quality bar per phase

| Phase | Bar |
|---|---|
| 0 Concept | No code. |
| 1 Prototype | Exempt (rule 2). Readable enough to learn from and to show in a learning note; nothing more. No conventions file yet: the prototype tool is provisional. |
| 2 Foundation | Write `docs/conventions.md` as soon as the engine and language ADR is accepted, before writing foundation code. From then on all new code follows it. |
| 3 to 5 | Conventions apply to all code. Self-review before every task is marked done. |

**Tier S (light track):** write a short `docs/conventions.md` at the start of Build
(formatter, naming, file organisation). If the prototype is promoted, bring it up to
the conventions gradually, as files are touched, not in one rewrite.

## 2. Writing `docs/conventions.md`

**When:** right after the stack decision (engine, language, versions) is accepted in
an ADR. It is part of the Phase 2 exit criteria (tier S: Build).

**How:**

1. **Start from the stack's official guidance:** the engine's or language's official
   style guide and the engine's documented project structure and idioms. Name the
   source in the file. If you are not sure a guide exists or what it says, say so and
   ask the user instead of inventing rules.
2. **Choose tooling:** a formatter and a linter (or the engine's equivalent), with
   one command each, or one command for both. Record the commands in
   `docs/conventions.md`, `AGENTS.md` and `README.md`. Prefer tools that are standard
   for the stack. If none exist, write that down and rely on the self-review.
3. **Adapt, do not copy:** keep only rules that matter for this game, add the
   stack-specific points from section 3 (comments, functions, errors), and include the
   engine idioms the project relies on (scene or entity organisation, signals or
   events, resource loading).
4. **Review with the user:** walk through the draft briefly, especially anything that
   differs from their habits. Their decision wins; record deviations from the official
   guide with a reason.
5. **Template:** `assets/templates/conventions.md`. Keep it short: a page or two.
   Rules the formatter or linter already enforce need only a one-line mention.

## 3. Principles that hold for every stack

The conventions file makes these concrete for the stack:

- **Readability first.** Names that say what something is in game terms
  (`jump_velocity`, not `v2`). Short functions with one purpose. Follow the engine's
  naming and file organisation, even where they differ from the user's habits.
- **Reuse after the second or third real case,** not before the first. Duplication is
  cheaper than the wrong abstraction (rule 12). Extract when the third copy appears,
  or when copies have started to drift.
- **Comments explain why, not what.** One line at the spot; longer explanations go in
  a learning note with a pointer (`references/learning.md`). Do not narrate the code,
  leave commented-out code, or keep stale comments.
- **No dead code or debug leftovers** in committed code: unused functions, temporary
  prints, disabled experiments. Debug tools behind the debug overlay are fine.
- **Errors in the game loop:** handle and log; keep the game running where possible.
- **Tuning values** in data files from Phase 2 (rule 8), not as literals scattered in
  code.
- **Tests** for pure logic (rules, maths, save/load), per `tech-checklist.md`.

## 4. Self-review before a task is done

Before marking a task `done` in `docs/status.md` (Phase 2 onwards):

- [ ] Formatter and linter run clean (or their absence is recorded in the conventions).
- [ ] Code follows `docs/conventions.md`.
- [ ] Tests for pure logic touched by the task pass.
- [ ] Comments explain why; no narration, dead code or debug leftovers.
- [ ] No speculative abstraction; duplication handled per section 3.
- [ ] Tuning values in data files.
- [ ] The game builds and runs (rule 3).
- [ ] Learning note written or updated, per learning mode.

Report problems found in the review to the user, with what was fixed; do not mark the
task done with known violations unless the user accepts them (record them in the
devlog).

In Phase 1, only the last two items apply.

## 5. Keeping the conventions current

- When a new convention is agreed (in a review, after a bug), add it to
  `docs/conventions.md` in the same change, and mention it in the devlog.
- Conventions are cheap to change and need no ADR, unless the change is hard to
  reverse (e.g. switching language).
- A convention that keeps getting broken is a signal: automate it with the linter, or
  drop it.
- If a convention would help every game on this stack, add it to
  `docs/framework-proposals.md` (e.g. as input for an engine add-on skill).
