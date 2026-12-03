# Phases

How a game moves from idea to release: the status file, gate checks, tracks by scope
tier, and each phase's purpose, outputs, exit criteria and common mistakes.

## Contents

1. Status file and evidence
   - Tasks
   - Resume here
2. Gate checks
3. Moving back
4. Tracks by scope tier
5. Timeboxes
6. Phase 0: Concept
7. Phase 1: Prototype
8. Phase 2: Technical foundation
9. Phase 3: Vertical slice
10. Phase 4: Production
11. Phase 5: Polish and release
12. After release: Retrospective

---

## 1. Status file and evidence

`docs/status.md` is the single source of truth for where the game is. It holds the
tier and track, the current phase and its start date, the phase timebox and time used,
the current phase's exit criteria as a checklist, and the phase history.

When a phase starts, copy its exit criteria from this file into `status.md`. Tick an
item only with **evidence**, written next to it:

- a commit hash or tag (`abc1234`, `prototype-final`);
- a file (`docs/playtests/2027-01-12-session.md`, `docs/decisions/ADR-0001-engine.md`);
- a devlog entry date, for declarations such as "feature-complete".

"I think it works" is not evidence. If the user says an item is done without evidence,
ask for it once, then tick it with "user confirmed, <date>" if they insist.

Exit criteria are numbered (C1, C2, ...) so tasks can refer to them.

### Tasks

Exit criteria are outcomes; tasks are the work. At the start of each phase, after
copying the exit criteria, break them down into tasks **with the user** and list them
in the Tasks table of `status.md`:

- **Size:** about one session of work. Split anything bigger.
- **Playable:** each task ends with the game building and running (rule 3).
- **Traceable:** each task names the criterion it serves (`C2`). A task that serves
  no criterion is either a new feature (rule 4) or not needed.
- **State:** `todo`, `doing`, `done`, or `dropped` with a reason. At most one task is
  `doing` at a time.
- **Done means done:** from Phase 2, a task is marked `done` only after the
  self-review in `code-quality.md`.

Plan only the current phase in detail. Add tasks as the work reveals them; do not plan
later phases beyond the pitch's timeboxes.

In **Phase 4** the task list is the prioritised backlog: ordered by priority, and new
feature tasks follow rule 4 (displace another or go on the cut list). For tier L,
each milestone gets its own task list.

At a **phase gate**, every remaining `todo` task is moved to the next phase's list,
put on the cut list, or dropped with a reason.

### Resume here

The "Resume here" block at the top of `status.md` holds what the next session needs to
continue, even if this one ends abruptly: current task, branch, unfinished work, what
is known to be broken, and the very next action.

Update it **when a task starts, finishes, or is interrupted**, not only at the end of
the session. The devlog is the session summary; "Resume here" is the live state.

## 2. Gate checks

Run these whenever the phase changes, forward or back:

1. **Exit criteria:** every item for the current phase is ticked with evidence. If
   not, name the unmet items and stop; the user may still decide to move on, which is
   recorded as a rule exception.
2. **Kill criteria:** re-read them in `docs/00-pitch.md` and ask the user whether any
   has triggered. Stopping is a valid result, not a failure (go to the retrospective).
3. **Time:** record the phase's estimate and actual time in the phase history.
   If the actual is more than 1.5 times the estimate, ask what caused it and note it
   for the retrospective.
4. **Next concepts:** name 3 to 5 concepts from `learning-path.md` for the next phase.
5. **Understanding:** list learning notes for systems touched in this phase that the
   user has not marked `can change alone`, and offer their "try it" exercises.
6. **Open tasks:** move each remaining `todo` task to the next phase, the cut list, or
   drop it with a reason.

Then write the new phase into `status.md`, copy its exit criteria, break them down
into tasks with the user, update "Resume here", and prepend a devlog entry announcing
the change.

## 3. Moving back

Going back is normal. Typical cases:

| From | Back to | When |
|---|---|---|
| 3 Vertical slice | 1 Prototype | Playtests show the core loop is not fun at slice quality. |
| 3 Vertical slice | 2 Foundation | The slice exposes a foundation problem (perf, architecture, tooling) that would be expensive in production. |
| 4 Production | 3 Vertical slice | A new content type or mechanic has not been proven at slice quality. |
| 5 Polish | 4 Production | A missing feature turns out to be necessary for release. |

Record the move in the phase history (with the reason) and in the devlog. Reset the
exit-criteria checklist for the phase you return to, keeping ticks that still hold.

## 4. Tracks by scope tier

The pitch sets the tier; the tier sets the track. Changing tier mid-project is a scope
decision: record it in the devlog and update `status.md`.

| Tier | Rough size | Track |
|---|---|---|
| S | Up to about 2 weeks of work: jam, experiment, toy | Light |
| M | Up to about 6 months | Full |
| L | Longer | Full, production split into milestones |

**Light track (tier S):**

- Phase 0 with the short pitch (one-sentence pitch, core loop, 1 to 3 pillars, kill
  criteria, timebox).
- Phase 1 as below. If the verdict is "go", the prototype **may be promoted** to the
  real game; record that decision in the devlog. This is the only exception to rule 2.
- **Build** replaces Phases 2, 3 and 4. Exit criteria:
  - [ ] Engine choice recorded in `docs/decisions/ADR-0001-engine.md` (the only required ADR).
  - [ ] Short `docs/conventions.md` (formatter, naming, file organisation) for the
        chosen stack (`code-quality.md`).
  - [ ] The game builds or exports with one documented command or action.
  - [ ] Playable from start to finish.
  - [ ] Playtested by at least one other person; notes in `docs/playtests/`.
  - [ ] `docs/credits.md` covers every asset.
  - [ ] Performance budget: only if a target platform is constrained.
- Phase 5 with only the `[S]` items of `release-checklist.md`.
- Short retrospective: what worked, what hurt, at most one proposed skill edit.

**Full track (tiers M and L):** all phases as below. For tier L, split Phase 4 into
milestones, each with its own exit criteria in `status.md` (e.g. "world 1 content-complete").

## 5. Timeboxes

Every phase gets a timebox in the pitch, in days or weeks of actual work. Starting
points for tier M, to be adjusted in retrospectives:

| Phase | Starting point |
|---|---|
| 0 Concept | 1 to 3 days |
| 1 Prototype | 1 to 2 weeks |
| 2 Foundation | 1 to 2 weeks |
| 3 Vertical slice | 2 to 6 weeks |
| 4 Production | the rest |
| 5 Polish and release | about 20 to 30% of the total |

Polish and release is almost always underestimated. When the user's estimate for it is
far below the starting point, say so once.

---

## 6. Phase 0: Concept

**Purpose:** decide whether the idea is worth a prototype.

**Agent's role:** interview the user with at most 5 to 7 focused questions (what the
player does most of the time, who it is for, what makes it different, the scope they
have in mind, what would make them stop). Then draft the pitch from the answers. Do not
invent features. Ask about the engine only if a decision depends on it now.

**Outputs:** `docs/00-pitch.md`; repository initialised with large-file handling for
assets; `AGENTS.md`, `docs/status.md`, `docs/devlog.md`, `docs/cut-list.md` and
`docs/credits.md` created (see `scaffold.md`).

**Exit criteria:**

- [ ] Pitch has: one-sentence pitch, target player, 3 pillars (1 to 3 for tier S),
      core loop in one sentence, what the player does 80% of the time, scope tier,
      timebox per phase, kill criteria, biggest risk.
- [ ] The core loop fits in one sentence, and the user can say what the player does
      most of the time.
- [ ] Kill criteria are concrete and checkable (e.g. "if 3 playtesters stop before
      5 minutes"), not vague ("if it isn't fun").
- [ ] Repository initialised and first commit made.

**Common mistakes:**

- The pitch lists features, not a loop. Ask: "what does the player do, second to
  second?"
- Generic pillars ("fun", "polished", "replayable") that cannot settle a design
  argument. A good pillar rules something out.
- Optimistic tier: a "small" game with progression, story, multiple biomes and
  online play is not small.
- Designing story, lore or a full feature list before the loop is proven.
- Choosing the engine first and fitting the idea to it, or spending Phase 0 comparing
  engines.

## 7. Phase 1: Prototype (throwaway)

**Purpose:** find out whether the core loop is fun, before any architecture.

**Rules:** pick the fastest tool the user can prototype in. It is a provisional choice,
recorded in one devlog line, not an ADR. Greybox only. No engine-agnostic abstractions.
Code may be ugly; constants in code are fine. Timeboxed in days. Disposable.

**Where:** `prototype/` by default. If the engine makes two projects in one repository
awkward, use a `prototype` branch or a separate repository, and record which in
`AGENTS.md`.

**Outputs:** playable build; at least one playtest note; a written verdict; learning
notes for the core concepts used.

**Exit criteria:**

- [ ] About 5 minutes of the core loop is playable.
- [ ] At least one playtest note in `docs/playtests/` (another person if at all possible).
- [ ] Verdict written in the devlog: **go** (to Phase 2), **change** (adjust the loop
      and prototype again, within a new timebox) or **stop** (to the retrospective).
- [ ] Learning notes for core concepts used, per learning mode.
- [ ] On "go": the last prototype commit is tagged `prototype-final`.

**Common mistakes:**

- Building menus, saving, settings or progression instead of the core loop.
- Making art or sound for an unproven loop.
- Setting up architecture "so the prototype can grow into the game".
- Overrunning the timebox in search of fun. If it is not fun after the timebox,
  that is the answer, or the loop needs a "change" verdict with a clear new hypothesis.
- Judging fun only by playing it yourself. The developer knows the controls and the
  intent; others do not.
- Avoiding the verdict, or calling "go" because time was invested (sunk cost).

## 8. Phase 2: Technical foundation

**Purpose:** choose the stack based on what the prototype showed, then build the
skeleton the game will grow on.

**Outputs:** ADR for engine and language; ADRs for other hard-to-reverse choices (save
format, networking model, target platforms); developer `README.md`; complete
`AGENTS.md`; learning notes for every foundation piece. Details:
`tech-checklist.md`.

**Exit criteria:**

- [ ] `ADR-0001-engine.md` accepted, referencing what the prototype showed.
- [ ] ADRs for any other hard-to-reverse choice made so far.
- [ ] `docs/conventions.md` written for the chosen stack, from its official guidance,
      right after the engine ADR (`code-quality.md`).
- [ ] Formatter and linter configured and runnable with one command (or their absence
      for this stack recorded in the conventions).
- [ ] A clean checkout builds and runs with one command, documented in `README.md`
      and `AGENTS.md`.
- [ ] Simulation separated from rendering and input; fixed timestep for simulation.
- [ ] Input goes through an abstraction (actions, not keys).
- [ ] Tuning values load from data files.
- [ ] Tests for pure logic run with one command.
- [ ] Performance budget (target frame time, memory) written down and visible in a
      debug overlay or profiler.
- [ ] Asset pipeline defined: where source assets live, how they get into the game.
- [ ] Learning notes for the foundation pieces.
- [ ] The prototype is deleted or archived (`prototype-final` tag keeps it reachable).

**Common mistakes:**

- Choosing the engine by popularity rather than by what the prototype needed and the
  target platforms.
- Porting prototype code wholesale "because it works", shortcuts included.
- Over-building: a custom entity-component system, plugin architecture or editor
  tooling before there is content that needs it.
- Writing foundation code before the conventions exist, then reformatting everything.
- Conventions copied from the user's previous (non-game) stack instead of the engine's
  own idioms.
- Simulation tied to frame rate (physics in a variable-timestep update), which later
  shows up as speed differences and jitter between machines.
- A performance budget nobody can see, so nobody notices when it is broken.
- Weeks of foundation work. If it exceeds its timebox, cut to what the slice needs.

## 9. Phase 3: Vertical slice

**Purpose:** one small, fully representative piece of the game at near-final quality,
to prove the game works as a whole, not just the loop.

**Outputs:** playable slice; first real playtest; GDD updated; first draft of
`docs/manual.md`; `docs/credits.md` current for every asset in the slice.

**Exit criteria:**

- [ ] The slice is playable from start to finish.
- [ ] Playtested by at least 3 people (recorded self-sessions only as a last resort);
      notes in `docs/playtests/`.
- [ ] Findings triaged into fix, defer or cut; deferred and cut items on the cut list.
- [ ] The slice runs within the performance budget on the target hardware.
- [ ] `docs/gdd.md` updated; `docs/manual.md` first draft.
- [ ] `docs/credits.md` covers every asset in the slice.
- [ ] Kill criteria re-checked (gate check 2).

**Common mistakes:**

- A slice that is too big, so it becomes half of production.
- A slice that is not representative: it skips the hardest content type or system.
- Polishing everything a little instead of one piece fully.
- Playtesting with friends who are kind, and helping players during the session.
  Watch silently; confusion is data.
- Ignoring game feel: the same mechanics with feedback, sound and transitions often
  test very differently.

## 10. Phase 4: Production

**Purpose:** build the content and features the slice proved out.

**Rules:** work from a prioritised list; keep `docs/cut-list.md` current; main is
playable at the end of every session; regular regression playtests.

**Exit criteria:**

- [ ] Feature-complete, declared in the devlog. No new features after this point
      without a gate decision.
- [ ] Content-complete, declared in the devlog.
- [ ] Cut list reviewed: everything not shipping is on it, with a reason.
- [ ] Regression playtest after content-complete; notes in `docs/playtests/`.
- [ ] Performance within budget across all content.
- [ ] `docs/credits.md` covers every asset.

For tier L, each milestone has its own exit criteria in `status.md`; these final ones
apply to the last milestone.

**Common mistakes:**

- Feature creep: new ideas added without displacing anything (rule 4).
- Building lots of content without tools, so every change is manual and slow.
- Balancing only by feel; no data, no notes on why numbers changed.
- Broken main for days, so playtests stop.
- "Feature-complete" that never gets declared, so polish never starts.

## 11. Phase 5: Polish and release

**Purpose:** bug triage, balance, game feel, performance, packaging, release.

**Outputs:** completed `release-checklist.md`; final `docs/manual.md`; store or
distribution page text.

**Exit criteria:**

- [ ] Every item in `release-checklist.md` ticked (tier S: the `[S]` items).
- [ ] Every asset in `docs/credits.md` has a licence that allows release; no
      placeholder ships unknowingly.
- [ ] `docs/manual.md` final.
- [ ] Store or distribution page text written.
- [ ] Release build made from a tagged commit.

**Common mistakes:**

- Polishing without priorities; fix what playtesters hit most first.
- Optimising by guesswork instead of profiler data.
- Discovering platform or store requirements late (capsule images, age ratings,
  signing, review times).
- Placeholder or unlicensed assets still in the build.
- Changing the save format after players have saves, without migration.
- Underestimating the time for the store page, trailer and screenshots.

## 12. After release: Retrospective

Also after a "stop" verdict, and after any painful lesson mid-project.

Fill `docs/retro/retrospective.md` from the template. Then:

- add specific proposals for this workflow to `docs/framework-proposals.md`;
- draft game-agnostic versions of learning notes worth sharing in
  `docs/retro/promote/<concept>.md`, from the knowledge-note template.

Do not edit the skill or the knowledge base from the game session; see
`evolution.md`.
