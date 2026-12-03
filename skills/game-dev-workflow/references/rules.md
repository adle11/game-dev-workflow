# Hard rules

Each rule has a starting phase, a reason, what it means in practice, and when bending
it is reasonable. When a request breaks a rule: say so once, give the reason, let the
user decide, and record the exception in the devlog.

---

## 1. Fun before architecture *(Phase 0-1)*

**Reason:** most game ideas fail on feel, not on code structure. Architecture built
before the loop is proven is usually built for the wrong game.

**In practice:** no foundation work until the Phase 1 verdict is "go". Questions like
"how should we structure this?" during Phase 1 get the answer "the simplest way that
lets us test the loop".

**Bending it:** when a technical risk *is* the core question (e.g. "can the engine
handle 10,000 units?"), a technical spike in Phase 1 is fine. Keep it as throwaway as
the rest of the prototype.

## 2. Prototypes are throwaway and labelled as such *(Phase 1)*

**Reason:** prototype code is written to answer one question fast. If it silently
becomes the foundation, its shortcuts become the game's architecture.

**In practice:** prototype code lives in `prototype/` (or a `prototype` branch or
repository), is tagged `prototype-final` on "go", and is deleted or archived in Phase 2.
Phase 2 code may copy *ideas* and small pieces, rewritten to foundation standards.

**Bending it:** tier S may promote the prototype to the real game, as an explicit
decision recorded in the devlog.

## 3. Always keep a playable build *(Phase 1+)*

**Reason:** a game that does not run cannot be playtested, and problems found days
later are much harder to trace. This is the game-dev equivalent of a green CI pipeline.

**In practice:** main runs at the end of every session. Work that cannot be finished in
one session goes on a branch or behind a switch that is off by default.

**Bending it:** never on main. Branches may be broken.

## 4. Scope is controlled by an explicit cut list *(Phase 0+)*

**Reason:** solo projects die from scope, not from technology. Scope grows one
reasonable-sounding idea at a time; an explicit list makes the growth visible.

**In practice:** a new feature displaces another, or goes on `docs/cut-list.md` with a
"bring back if..." condition. Details: `scope-rules.md`.

**Bending it:** bug fixes and changes that come straight from playtest findings are not
new features. Anything that adds content, a mechanic or a system is.

## 5. Decisions that are hard to reverse get a decision record *(Phase 2+)*

**Reason:** months later nobody (including the user) remembers why the save format or
engine was chosen, and the reasons decide whether changing it is safe.

**In practice:** an ADR in `docs/decisions/` for engine and language, save format,
networking model, target platforms, and anything else expensive to undo. Easy-to-change
choices go in the devlog at most.

**Bending it:** tier S needs only the engine ADR.

## 6. Performance budgets are set early and measured *(Phase 2+)*

**Reason:** performance problems found late are expensive, because the content that
causes them already exists. A budget nobody can see is not a budget.

**In practice:** target frame time and memory are written down in Phase 2 (for example
16.6 ms per frame for 60 fps on the minimum target hardware) and visible in a debug
overlay or profiler during development. Details: `tech-checklist.md`.

**Bending it:** tier S only if a target platform is constrained (web, mobile, old
hardware).

## 7. Separate simulation from rendering and input *(Phase 2+)*

**Reason:** it enables a fixed timestep (consistent behaviour on every machine),
replays, testing game rules without a screen, and tuning. It is the one piece of
"architecture" worth doing early.

**In practice:** game state is updated in a fixed-timestep simulation step that does
not draw anything; rendering reads the state (and may interpolate); input is turned into
actions that the simulation consumes. How strictly depends on the engine; follow its
idioms (`tech-checklist.md`).

**Bending it:** purely presentational code (particles, UI animation) can run on the
variable frame update.

## 8. Balance numbers live in data files, not in code *(Phase 2+)*

**Reason:** tuning is most of the work in a game. Values in data files can be changed
without recompiling, compared between versions, and later edited with tools.

**In practice:** speeds, damage, costs, timings, spawn rates and curves are loaded from
data files (or engine resources) from Phase 2. In the prototype, constants in code are
fine.

**Bending it:** values that are true constants (physics units, grid size) can stay in code.

## 9. Placeholder art and audio are fine until the vertical slice *(Phase 1-2)*

**Reason:** polished assets for an unproven loop are wasted when the loop changes, and
they make it emotionally harder to change.

**In practice:** greyboxes, primitive shapes, free placeholder packs, generated sounds.
Real art direction starts with the vertical slice.

**Bending it:** if the core of the game *is* visual or audio (a rhythm game, a mood
piece), a small amount of representative art or sound may be needed to test the loop.

## 10. Know where every asset came from *(Phase 1+)*

**Reason:** placeholders grabbed "just for now" are how unlicensed assets end up in a
release. Tracing sources months later is often impossible.

**In practice:** every third-party or generated asset gets a line in `docs/credits.md`
(source, author, licence, placeholder yes/no) in the same change that adds it. Own
assets get a line marked "own".

**Bending it:** no exceptions, including in the prototype. One line is cheap.

## 11. Playtest early and watch silently *(Phase 1+)*

**Reason:** observed behaviour beats opinion, including the developer's. The developer
knows the controls and the intent; players do not.

**In practice:** a playtest note for each session (`playtests/` template). Watch, do
not explain or help; record what players did, where they got stuck, what they said.
Opinions ("I'd add a map") are recorded but weighted below observed behaviour.

**Bending it:** solo with no testers available, recorded self-sessions are a last
resort, not a substitute.

## 12. Resist enterprise reflexes, keep the useful discipline *(all phases)*

**Reason:** habits that make business software maintainable (layering, dependency
injection, abstraction for future flexibility) add indirection to a game loop that
needs to stay fast to change and easy to follow. But much of that discipline still
pays off.

**In practice:** no default layering, DI frameworks, repository patterns or
abstraction for hypothetical futures in the game loop. Keep version control,
one-command builds, tests for pure logic (rules, maths, save/load) and written
decisions. Details: `enterprise-to-games.md`.

**Bending it:** tools, build scripts and backend services (if any) are ordinary
software; normal practice applies there.

## 13. Write things down at the end of each session *(all phases)*

**Reason:** the next session may be days later, or in another agent. Anything not
written down is lost.

**In practice:** keep "Resume here" and the task list in `docs/status.md` current
while working (a session can end abruptly); at the end, prepend a `docs/devlog.md`
entry (what changed, what is next, open questions, rule exceptions, learning notes and
assets added) and tick criteria with evidence.

**Bending it:** a session with no changes needs no entry.

## 14. No significant system without an explanation *(Phase 1+, per learning mode)*

**Reason:** if the user cannot explain a system, they cannot tune or debug it without
the agent.

**In practice:** a learning note per `learning.md` and the project's learning mode.

**Bending it:** learning mode `off` replaces notes with short "why" comments.

## 15. Code follows the game's conventions *(Phase 2+)*

**Reason:** good conventions depend on the stack: what is idiomatic in one engine or
language is wrong in another. Writing them down once the stack is known, from its
official guidance, keeps the code consistent across sessions and agents, and stops
habits from a previous stack leaking in.

**In practice:** right after the engine and language ADR, write `docs/conventions.md`
with the user and set up a formatter and linter (`code-quality.md`). From then on, new
code follows it, and each task gets a self-review before it is marked done.

**Bending it:** the Phase 1 prototype is exempt (rule 2). Tier S writes a short
version at the start of Build. Deviations agreed with the user are recorded in the
conventions file.
