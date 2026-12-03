# Technical foundation checklist

What a game's technical foundation needs, why, and the minimum that is good enough.
Most items belong to Phase 2; some come later. Always follow the chosen engine's idioms:
an engine is a framework, and fighting its model costs more than it saves.

## Contents

1. Version control
2. One-command build and run
3. Game loop and fixed timestep
4. Simulation separate from rendering
5. Input abstraction
6. Data-driven tuning
7. Asset pipeline
8. Debug overlay
9. Performance budget and profiling
10. Tests for pure logic
11. Later: save system, randomness, packaging

---

## 1. Version control *(Phase 0)*

- **Why:** history for "always playable", safe experiments, tagging prototypes and
  releases.
- **Minimum:** a repository from the first day, with the engine's recommended ignore
  file and large-file handling (e.g. Git LFS) for binary assets (images, audio, models,
  video). Configure large-file handling **before** the first binary asset is committed;
  moving assets into it later rewrites history.

## 2. One-command build and run *(Phase 2)*

- **Why:** if building needs remembered steps, it breaks when steps are forgotten, and
  agents cannot verify their own changes.
- **Minimum:** one command (or script) that builds and starts the game from a clean
  checkout, documented in `README.md` and `AGENTS.md`. A second command runs the tests,
  and a third formats and lints the code (set up with `docs/conventions.md`, see
  `code-quality.md`). For engines with an editor-only build, script the editor's
  command-line export.

## 3. Game loop and fixed timestep *(Phase 2)*

- **Why:** frame rates vary between machines and moments. Simulation that advances by
  the frame's duration behaves differently at 30 and 144 fps (collisions missed, jumps
  higher, physics unstable).
- **Minimum:** game rules and physics advance in fixed steps (e.g. 60 per second). The
  usual pattern: accumulate elapsed time, run as many fixed steps as fit, carry the
  remainder, and let rendering interpolate between the last two states. Most engines
  provide a fixed update (a physics process, a fixed-update callback); use it rather
  than writing your own.
- **Watch for:** the "spiral of death" (a slow step causes more steps next frame); cap
  the number of steps per frame.

## 4. Simulation separate from rendering *(Phase 2)*

- **Why:** enables the fixed timestep, testing rules without a screen, replays and
  tuning (rule 7).
- **Minimum:** game state and rules live in code that does not draw; drawing code reads
  the state. In node or component based engines this can mean separate scripts or
  components for logic and visuals, rather than separate layers.

## 5. Input abstraction *(Phase 2)*

- **Why:** physical keys and buttons change (rebinding, gamepads, touch); game logic
  should not care.
- **Minimum:** logic reads **actions** ("jump", "move_left"), mapped to inputs in one
  place. Most engines have an input-action system; use it. Know the difference between
  polling (is the button held now?) and events (was it pressed this frame?).

## 6. Data-driven tuning *(Phase 2)*

- **Why:** tuning is most of the work in a game (rule 8).
- **Minimum:** balance values load from data files or engine resources (JSON, TOML,
  CSV or the engine's own format), kept in one known folder documented in the README.
  Hot reload (changing values while the game runs) is a strong bonus.

## 7. Asset pipeline *(Phase 2)*

- **Why:** without a convention, source files, exports and imports get mixed up and
  assets are lost or duplicated.
- **Minimum:** decide and document where source assets live (layered art files, project
  files of audio tools), where exported game-ready assets live, naming conventions, and
  import settings (e.g. pixel art filtering). Every third-party asset gets a line in
  `docs/credits.md` (rule 10).

## 8. Debug overlay *(Phase 2)*

- **Why:** problems that cannot be seen are not noticed.
- **Minimum:** a toggleable overlay with frame time (ms, not only fps), and the counts
  that matter for this game (entities, draw calls, active physics bodies). Useful later:
  toggles for collision shapes, a slow-motion or step mode, a quick-restart key. Strip
  or disable it in release builds.

## 9. Performance budget and profiling *(Phase 2, used through Phase 5)*

- **Why:** rule 6. Problems caught early are cheap.
- **Minimum:** write down the target frame rate and the minimum target hardware. Frame
  budget: 16.6 ms at 60 fps, 33.3 ms at 30 fps; leave headroom (aim for about 70 to 80%
  of the budget). Set a memory budget if the platform is constrained (web, mobile).
  Learn the engine's profiler early, and profile before optimising: guesses about
  hotspots are usually wrong.
- **Watch for:** memory allocation every frame in garbage-collected languages, which
  causes periodic stutters (garbage-collection spikes).

## 10. Tests for pure logic *(Phase 2+)*

- **Why:** some game code is ordinary logic, and tests catch regressions in it cheaply.
- **Worth testing:** game rules (damage, scoring, win conditions), maths (curves,
  interpolation, grid and coordinate conversions), state machines, save/load round
  trips, procedural generation with a fixed seed.
- **Not worth unit testing:** rendering, feel, animation timing, anything that is
  judged by playing. Playtests cover those.
- **Minimum:** the engine's test framework or a plain one, run with one command.

## 11. Later

- **Save system** *(when the game needs one, Phase 4 at the latest):* a versioned
  format (a version number in every save), an ADR, a load test per version, migration
  for old saves after release. Write saves atomically (to a temporary file, then
  rename) so a crash cannot corrupt them.
- **Randomness:** use a seedable random generator for gameplay, so bugs and generated
  content can be reproduced. Log the seed.
- **Packaging** *(Phase 5):* scripted builds per target platform, version number from
  one place, release builds made from tagged commits. See `release-checklist.md`.
