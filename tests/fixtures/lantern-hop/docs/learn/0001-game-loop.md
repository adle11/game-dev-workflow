# 0001: Game loop and delta time (in Lantern Hop)

- **Date / phase / commit:** 2026-11-24 / 1 / (fixture)
- **Code:** `prototype/game.js`, `frame`
- **Tags:** loop
- **Knowledge base:** none

## What we built

A loop that runs once per display refresh via `requestAnimationFrame`. Each run
measures the time since the previous one (`dt`), moves the player by `SPEED * dt`, and
redraws the whole screen.

## The concept

A game does not wait for requests: it runs a loop many times per second. Each pass
reads input, updates the game state, and draws. Because the number of passes per
second varies between machines, movement is scaled by the elapsed time ("delta
time"), so the player moves the same distance per second at 30 or 144 frames per second.

## Why this way

- `requestAnimationFrame` is the browser's built-in loop, synced to the display.
- `dt` is capped at 0.1 s so a paused tab does not teleport the player when it resumes.
- No fixed timestep yet: fine for the prototype; Phase 2 adds one (rule 7).

## How it works

```js
function frame(now) {
  const dt = Math.min((now - last) / 1000, 0.1);
  last = now;
  if (keys.has('ArrowLeft')) player.x -= SPEED * dt;
  if (keys.has('ArrowRight')) player.x += SPEED * dt;
  // ...draw...
  requestAnimationFrame(frame);
}
```

## Enterprise lens

Like an event loop, but it runs continuously whether or not anything happened, and
every pass must finish within one frame (about 16.6 ms at 60 fps).

## Pitfalls

- Player speed differs between machines: movement is not multiplied by `dt`.
- Player jumps across the screen after switching tabs: `dt` is not capped.

## Try it

1. Remove `* dt` from the movement lines. Expect: the player moves much faster on a
   high-refresh display than on a 60 Hz one.
