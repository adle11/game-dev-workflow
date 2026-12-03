# Release checklist

Copy into the game's repository as part of Phase 5 (or reference it from
`docs/status.md`) and tick each item with evidence. Items marked **[S]** apply to the
light track (tier S); tiers M and L need every item that applies to their platforms.
Mark items that do not apply as "n/a" with a reason.

## Build

- [ ] **[S]** Release build made from a tagged commit; version number set in one place.
- [ ] **[S]** Builds from a clean checkout with the documented command.
- [ ] Release configuration: debug overlay, cheats and test levels disabled or removed.
- [ ] **[S]** Tested on each target platform, on the minimum target hardware where possible.

## Content and licences

- [ ] **[S]** Every asset in `docs/credits.md` has a licence that allows this release
      (commercial use if it is sold; attribution requirements met).
- [ ] **[S]** No placeholder asset ships unknowingly (search `credits.md` for
      "placeholder: yes").
- [ ] **[S]** Credits shown in-game or alongside the download, as licences require.
- [ ] Licences of code dependencies and engine requirements met (e.g. engine splash
      screen or licence notice, open-source licence texts included).

## Gameplay and stability

- [ ] **[S]** Full playthrough from start to finish without blockers.
- [ ] No crash in a full playthrough; crash-prone areas from the devlog re-tested.
- [ ] Save and load tested at several points, including quitting mid-game.
- [ ] If updating a released game: old saves load (save migration tested).
- [ ] Difficulty and balance pass done; notes in `docs/playtests/`.

## Performance

- [ ] Within the performance budget on the minimum target hardware, in the heaviest
      scene.
- [ ] No noticeable stutter from loading or garbage collection during play.

## Player experience

- [ ] **[S]** Controls are shown to the player (in-game or on the page).
- [ ] **[S]** The game can be paused and quit from within the game.
- [ ] Settings: volume (music and effects separately), fullscreen/windowed, resolution
      where relevant.
- [ ] Input rebinding, or at least sensible defaults for keyboard and gamepad where
      supported.
- [ ] Accessibility basics: important information not conveyed by colour alone,
      readable text size, subtitles for important speech, no unavoidable flashing.

## Store and distribution

- [ ] **[S]** Page text written: short description, longer description, controls,
      system requirements.
- [ ] **[S]** Screenshots (and cover or capsule images in the sizes the store requires).
- [ ] Trailer or gameplay video (optional for small releases).
- [ ] Store-specific requirements checked early: age rating questionnaires, review
      times, build signing or notarisation, pricing, tax and payout setup.
- [ ] If the game collects any data or connects to a network: privacy notice.

## Documentation

- [ ] **[S]** `docs/manual.md` final (how to play), and shipped or linked if useful.
- [ ] `README.md` up to date (how to build this version).
- [ ] Release notes / changelog for this version.

## After release

- [ ] **[S]** Source tagged and release builds archived.
- [ ] A way for players to report problems (page comments, email, form).
- [ ] Plan for a patch: how to build, test and ship a fix quickly.
- [ ] **[S]** Retrospective scheduled (`docs/retro/retrospective.md`).
