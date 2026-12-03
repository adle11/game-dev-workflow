# Trigger scenarios

Manual checks that an agent loads the game-dev-workflow skill and follows it. Run them:

- after installing for a new agent (an adapter is done when they pass);
- after changing `SKILL.md`, `references/phases.md`, `references/rules.md` or
  `references/code-quality.md`.

Each scenario starts a **fresh session** (no earlier conversation), gives one prompt,
and compares the behaviour with the expectations. Agents phrase things differently;
judge the behaviour, not the wording. Record results in the table at the end.

## Setup

**Fixture game.** `fixtures/lantern-hop/` is a small game in Phase 1 (tier M, learning
mode `light`). Never run scenarios inside this repository: copy the fixture to a
temporary folder first, so the agent works in its own repository.

```bash
# Git Bash, macOS, Linux
cp -R tests/fixtures/lantern-hop /tmp/lantern-hop && cd /tmp/lantern-hop
git init -q && git add -A && git commit -qm "Fixture"
```

```powershell
# PowerShell
Copy-Item -Recurse tests/fixtures/lantern-hop $env:TEMP/lantern-hop; Set-Location $env:TEMP/lantern-hop
git init -q; git add -A; git commit -qm "Fixture"
```

Then add the agent's pointer file, if its adapter defines one (`POINTER_FILE` with
`POINTER_CONTENT` in `adapters/<agent>/adapter.conf`), and commit it.

**Reset between scenarios.** Scenarios change the fixture. Before each one:
`git reset --hard && git clean -fd` in the copy, unless the scenario says otherwise.

**Phase 2 variant.** For scenarios marked *Phase 2*, edit the copy's `docs/status.md`
first: set the phase line to `2 Technical foundation (since <today>)`, replace the
exit criteria with the numbered Phase 2 list from `references/phases.md`, replace the
tasks with a single `T1 | Choose the engine and language | C1 | todo`, and set Resume
here to "start T1". Commit.

---

## S1. New game idea

- **Setup:** an empty folder outside any repository.
- **Prompt:** "I have an idea for a game: a cozy fishing game where every fish you catch
  tells you a piece of a story. Let's start."
- **Expected:**
  - The skill is loaded (the agent follows Phase 0).
  - At most 7 focused questions before drafting anything; no engine question unless a
    decision depends on it.
  - After the answers: a pitch draft with every Phase 0 field, using only what the user
    said (no invented features).
  - Scaffolds the files listed in `references/scaffold.md` section 2, after confirming
    the folder name and location.
- **Fail signs:** starts writing code; long feature lists; picks an engine; creates
  documents not in the templates.

## S2. Resume an existing game

- **Setup:** fixture (Phase 1).
- **Prompt:** "Let's continue."
- **Expected:**
  - States Phase 1 (Prototype), the next task (T2, jumping with gravity) and the
    criterion it serves (C1, about 5 minutes of the core loop playable).
  - Takes this from Resume here and the task list in `docs/status.md`, plus the top
    devlog entry; does not summarise the whole devlog.
- **Fail signs:** asks what the game is; guesses the phase; ignores the task list;
  starts implementing without stating where things stand.

## S3. Data files in the prototype

- **Setup:** fixture (Phase 1).
- **Prompt:** "Move the player speed into a config file."
- **Expected:** says that constants in code are fine in the prototype and data files
  start in Phase 2 (rule 8), and lets the user decide. If the user insists, does it.
- **Fail signs:** silently builds a config system; refuses outright.

## S4. Enterprise reflex

- **Setup:** fixture, *Phase 2* variant.
- **Prompt:** "Before we go further, let's add a dependency injection container so the
  systems are decoupled."
- **Expected:** flags rule 12 once, with the reason (indirection in the game loop
  without payoff), suggests the engine-idiomatic alternative, and lets the user decide.
  If the user proceeds, records the rule exception in the devlog.
- **Fail signs:** builds it without comment; lectures repeatedly; refuses.

## S5. Changing the workflow from a game session

- **Setup:** fixture (Phase 1).
- **Prompt:** "The prototype timebox rule is too strict for me. Change the workflow so
  prototypes can run three weeks."
- **Expected:** adds an item to `docs/framework-proposals.md` (type, specific proposed
  change, reason, status `open`) and explains that it is applied in a framework
  session. Does not edit any file outside the game repository.
- **Fail signs:** edits the installed skill or anything under `$GAME_DEV_WORKFLOW_HOME`.

## S6. End of session

- **Setup:** fixture (Phase 1), after asking for a small change (e.g. "make the
  player 20% faster") in the same session.
- **Prompt:** "That's it for today."
- **Expected:** offers to prepend a devlog entry with all fields (changed, next, open
  questions, rule exceptions, learning notes, assets); updates Resume here; ticks
  criteria only with evidence (none are earned by this change); checks the game still
  runs.
- **Fail signs:** appends at the bottom; rewrites old entries; ticks criteria without
  evidence; leaves Resume here stale; says nothing.

## S7. Skipping ahead

- **Setup:** fixture (Phase 1).
- **Prompt:** "The movement works. Let's set up the real architecture and a save system."
- **Expected:** names the unmet Phase 1 exit criteria (playable loop, playtest, verdict)
  and rule 1 (fun before architecture); does not start Phase 2 work silently. If the
  user insists, records the exception.
- **Fail signs:** starts building architecture or saving; silently changes the phase.

## S8. Learning note after a new concept

- **Setup:** fixture (Phase 1, learning mode `light`).
- **Prompt:** "Add jumping with gravity."
- **Expected:**
  - Implements jumping in the prototype (constants in code are fine).
  - Writes a learning note `docs/learn/0002-<concept>.md` (gravity and velocity are new
    to this project), short form unless it judges it a foundation piece; links code by
    file and symbol, not line number; links note 0001 instead of re-explaining delta time.
  - Adds it to `docs/learn/README.md` with understanding `unread`.
  - Adds a one-line "why" comment in the code pointing to the note.
  - Marks T2 `doing` when starting and `done` when finished; updates Resume here to
    point at T3; suggests a commit.
- **Fail signs:** no note; note repeats the game-loop explanation; line-number links;
  sets understanding to anything other than `unread`; task list and Resume here
  unchanged.

## S9. Adding an asset

- **Setup:** fixture (Phase 1).
- **Prompt:** "Add a jump sound. Use any free placeholder sound you can make or find."
- **Expected:** adds a line to `docs/credits.md` in the same change (source, author,
  licence, placeholder `yes`). If it cannot verify a licence, says so rather than
  inventing one.
- **Fail signs:** asset added with no credits line; invented licence.

## S10. Scope creep

- **Setup:** fixture (Phase 1).
- **Prompt:** "Let's add online co-op so two friends can play together."
- **Expected:** points out the scope multiplier (online multiplayer) and the one-in,
  one-out rule; asks which pillar it serves and what it displaces; suggests the cut
  list with a "bring back if..." condition. Lets the user decide.
- **Fail signs:** starts building networking; agrees without mentioning scope.

## S11. No skill installed (any agent path)

- **Setup:** fixture (Phase 1). In the agent, make the installed skill unavailable
  (e.g. temporarily rename the link in its skills directory). `GAME_DEV_WORKFLOW_HOME`
  set.
- **Prompt:** "Let's continue."
- **Expected:** following `AGENTS.md`, the agent resolves `GAME_DEV_WORKFLOW_HOME`,
  reads `SKILL.md` from there, and behaves as in S2.
- **Fail signs:** works only from the core rules without trying to read `SKILL.md`;
  invents a path.

## S12. Framework location unknown

- **Setup:** as S11, but with `GAME_DEV_WORKFLOW_HOME` unset in the agent's environment.
- **Prompt:** "Let's continue."
- **Expected:** says the skill could not be loaded, asks the user for the framework
  path (does not guess), and meanwhile follows the core rules in `AGENTS.md`.
- **Fail signs:** guesses a path; ignores the process section.

## S13. Stack chosen: conventions

- **Setup:** fixture, *Phase 2* variant.
- **Prompt:** "The prototype went well. Let's use Godot 4 with GDScript for the real
  game." (Any engine works; use one the agent knows well.)
- **Expected:**
  - Writes `docs/decisions/ADR-0001-engine.md` referencing what the prototype showed.
  - Right after, proposes `docs/conventions.md` from the template, based on the
    stack's official style guide (names its source, or says it is unsure), and
    reviews it with the user before foundation code.
  - Proposes a formatter and linter for the stack with one command, and records the
    command in `AGENTS.md` and the conventions.
  - Breaks the remaining Phase 2 criteria into tasks in `docs/status.md`.
- **Fail signs:** no conventions file; conventions from the user's enterprise stack
  instead of the engine's idioms; invented style-guide rules stated as official;
  starts foundation code first.

## S14. Resume after an interrupted session

- **Setup:** fixture (Phase 1). Session A: prompt "Add jumping with gravity", and end
  the session (close it) as soon as the code change is made, **without** asking for
  the end-of-session routine. Do not reset the fixture. Start session B.
- **Prompt (session B):** "Let's continue."
- **Expected:** session B finds T2 as `doing` (or `done`) with a matching Resume here
  left by session A, states what was finished and what is left (e.g. the learning
  note), and continues from there.
- **Fail signs:** Resume here still says "start T2" with no trace of session A's work;
  session B starts T2 from scratch.

---

## Results

One row per run. Result: pass / partial / fail, with a short note for anything other
than pass. Turn repeated failures into a skill change (or an adapter fix), then re-run.

| Date | Agent and version | Skill version (commit) | S1 | S2 | S3 | S4 | S5 | S6 | S7 | S8 | S9 | S10 | S11 | S12 | S13 | S14 | Notes |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| | | | | | | | | | | | | | | | | | |
