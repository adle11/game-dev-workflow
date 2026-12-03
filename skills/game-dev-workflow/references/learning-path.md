# Learning path

Concepts the user is likely to meet in each phase. It is a map, not a syllabus: notes
are written only when a concept actually shows up in the code.

At each phase gate, name 3 to 5 concepts from the next phase that fit this game, with
one line each on how the user will recognise them when they appear. Pick by relevance
to the game, not in list order.

---

## Phase 0: Concept

| Concept | You'll notice it when... |
|---|---|
| Core loop | You try to say what the player does every few seconds, and every few minutes. |
| Design pillars | Two good ideas conflict and you need a rule to choose. |
| Mechanics, dynamics, aesthetics | A simple rule (mechanic) produces behaviour (dynamic) that creates a feeling (aesthetic) you did not design directly. |
| Scope tiers and multipliers | A small idea quietly needs a save system, a story and online play. |
| Kill criteria | You notice you are reluctant to define when you would stop. |

## Phase 1: Prototype

| Concept | You'll notice it when... |
|---|---|
| Game loop | You look for `main()` and find an engine calling your code every frame. |
| Delta time | Movement speed changes with frame rate. |
| Input: polling vs events | A jump triggers twice, or a quick tap is missed. |
| Collision detection vs response | Objects overlap, tunnel through walls, or stick to them. |
| Simple state machines | The player can attack while dead, or jump while jumping. |
| The engine's scene model | You wonder where objects live, who owns them, and when they are freed. |
| Vectors and coordinate spaces | Something moves the wrong way after being rotated or parented. |
| Greyboxing | You are tempted to draw a proper sprite. |
| Running a first playtest | A tester does something you never expected in the first 30 seconds. |

## Phase 2: Technical foundation

| Concept | You'll notice it when... |
|---|---|
| Fixed vs variable timestep | Physics behaves differently on a fast and a slow machine. |
| Interpolation between simulation steps | Movement stutters even though the frame rate is high. |
| Separating simulation from rendering | You want to test a rule without opening a window. |
| Input actions and mapping | You add gamepad support and nothing in the game logic should change. |
| Data-driven tuning | You recompile for the tenth time to change one speed value. |
| Asset pipeline and import settings | Pixel art looks blurry, or a source file and its export disagree. |
| Frame budget and profiling | The game feels fine but the overlay says 22 ms per frame. |
| Allocation and garbage-collection spikes | Smooth play has a small hitch every few seconds. |
| Decision records for engine choices | You need to justify the engine to yourself in six months. |

## Phase 3: Vertical slice

| Concept | You'll notice it when... |
|---|---|
| Game feel and "juice" | Mechanics work but feel flat; a tiny screen shake changes everything. |
| Easing and tweening | Linear movement looks robotic. |
| Camera behaviour | The player feels sick, lost, or blind to what is coming. |
| Animation state machines | Animations pop, overlap, or play at the wrong time. |
| Audio feedback | Testers miss that they took damage. |
| UI flow and HUD | Testers do not find the next step, or ignore a number on screen. |
| Onboarding / teaching through play | Testers skip the tutorial text and get stuck. |
| Level design basics | Testers go the wrong way, or miss the thing you built for them. |
| Running playtests well | You want to explain, and must not. |

## Phase 4: Production

| Concept | You'll notice it when... |
|---|---|
| Save systems and versioning | Old saves break after a change. |
| Content pipelines and tools | Adding one level takes an afternoon of manual steps. |
| Balancing | One strategy dominates, or one option is never used. |
| Difficulty curves and pacing | Testers are bored at minute 10 and quit at minute 30. |
| Economies (resources, currencies) | Players hoard everything, or run out with no way back. |
| Object pooling | Spawning many objects causes stutter. |
| Pathfinding and steering | Enemies walk into walls or get stuck on corners. |
| Regression playtesting | Something that worked last month is broken. |

## Phase 5: Polish and release

| Concept | You'll notice it when... |
|---|---|
| Optimisation with profiler data | Your guess about the slow part is wrong. |
| Platform packaging | It works in the editor and not in the exported build. |
| Store requirements | The store asks for image sizes, ratings and descriptions you do not have. |
| Release management | You need to rebuild exactly what you shipped two weeks ago. |
| Patching | A player reports a blocker the day after release. |
| Accessibility basics | A tester cannot tell two colours apart, or cannot use the default controls. |

## Genre-dependent concepts (any phase)

Name these only when the game needs them:

- tilemaps and grid-based movement;
- physics tuning (mass, friction, damping) and when to avoid physics engines;
- procedural generation and seeded randomness;
- particle systems;
- shaders and render order;
- turn-based state and undo;
- AI behaviour models (state machines, behaviour trees, utility AI);
- networking models (lockstep, client-server, rollback).
