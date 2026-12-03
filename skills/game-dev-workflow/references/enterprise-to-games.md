# From enterprise development to games

What changes when an experienced business-software developer starts making games: which
habits transfer, which change shape, and which hurt. Use it to explain *why* game code
looks the way it does, and to flag reflexes (rule 12). If the user's background in the
profile is different, adapt the comparisons to it.

## The core differences

| Enterprise | Games |
|---|---|
| Requirements are known (or discoverable) up front. | Requirements are discovered by playing. Fun cannot be specified, only found. |
| Correctness is the goal. | Feel is the goal; "correct" physics can feel wrong. |
| Requests arrive; latency is measured per request. | A loop runs 30 to 144 times per second; everything in one frame shares 16.6 ms (at 60 fps). |
| Code lives for years; flexibility pays off. | Most game code lives for one title; prototype code for days. |
| Data lives in databases; state is persisted continuously. | State lives in memory; persistence is a save file at chosen moments. |
| Errors are reported and the request fails. | The game must keep running; a crash loses the player's progress. |
| Users read the docs and follow flows. | Players skip text, mash buttons and try everything. |

## Habits that hurt in the game loop

| Reflex | Why it hurts | Do instead |
|---|---|---|
| Layered architecture (controller, service, repository) | Indirection with no payoff: there is no swappable persistence or transport in the loop. | Follow the engine's model (scenes, nodes, entities, components); keep logic near the things it acts on. |
| Dependency injection containers | Hides where things come from; engines already provide lookup (scene tree, component queries). | Explicit references, engine lookup, a few well-known global services. |
| Deep inheritance hierarchies | Game objects mix behaviours unpredictably (a flying, burning, collectible enemy). | Composition: components or child nodes that each add one behaviour. |
| Abstraction for hypothetical futures | The game will change in ways nobody predicts; abstractions guess wrong. | Write the concrete thing; refactor when the second real case appears. |
| Events or messaging for everything | Hard to trace in a frame-based loop; order of handling matters. | Direct calls within a system; events (signals) for genuinely decoupled reactions such as UI updates. |
| Allocating freely (new objects every frame) | Garbage-collection pauses show up as stutter. | Reuse objects, pool frequently spawned things (bullets, particles), allocate at load time. |
| Avoiding all global state | Games have natural singletons (audio, input, game state), and engines support them. | A few deliberate globals, named clearly. Not a dumping ground. |
| Exceptions for control flow | Expensive and disruptive in a per-frame loop. | Check and handle in place; log and keep running. |
| Unit-testing everything, TDD for gameplay | Feel cannot be asserted; tests for tuning-dependent behaviour break with every tweak. | Unit-test pure logic; playtest everything else. |
| Polishing code in the prototype | Prototype code answers one question and is thrown away. | Ugly and fast in Phase 1; quality from Phase 2. |
| Designing everything before building | The design changes after the first playtest. | Prototype first, document what survives. |

## Habits that transfer (keep them)

- **Version control and small commits:** even more useful with an always-playable main.
- **Automation:** one-command builds, scripted exports, test runs.
- **Written decisions (ADRs):** for hard-to-reverse choices.
- **Profiling before optimising:** the same discipline, with a frame budget instead of
  an SLA.
- **Debugging discipline:** reproduce, isolate, then fix. Seeded randomness and
  recorded inputs make game bugs reproducible.
- **Refactoring when duplication becomes real:** after the second or third case, not
  before the first.
- **Estimating and timeboxing:** with a larger margin; polish takes longer than expected.
- **Normal practice for tools and services:** build scripts, content tools, backends
  are ordinary software.

## Concepts with no close enterprise equivalent

Explain these from scratch when they first appear, and write learning notes:

- delta time and fixed timestep;
- game feel and "juice" (screen shake, hit-stop, easing, particles, sound feedback);
- frame-based thinking: things happen *over* frames, not in a single call;
- coroutines or per-frame state machines for behaviour over time;
- spatial thinking: coordinate spaces, vectors, collision layers;
- floating-point drift and its effect on determinism.

## Analogies that help, with limits

| Game concept | Enterprise analogy | Where it breaks |
|---|---|---|
| Game loop | Event loop or request pipeline | Runs continuously at a fixed cadence, whether or not anything happened. |
| Fixed timestep | Scheduled batch job at a fixed interval | Must catch up after slow frames, and rendering interpolates between runs. |
| Scene tree / entity system | Object graph / DOM | Nodes also have per-frame behaviour and lifetimes tied to the scene. |
| State machine (player, enemy, UI) | Workflow or order status | Transitions happen many times per second and depend on timing. |
| Data files for tuning | Configuration / feature flags | Values change constantly and interact; tuning is design, not ops. |
| Save file | Database snapshot / serialisation | Must survive format changes across versions with no migration server. |
| Object pooling | Connection pooling | The reason is avoiding allocation stutter, not expensive setup. |
| Playtest | User acceptance testing | The question is "is it fun and clear?", not "does it meet the spec?". |
