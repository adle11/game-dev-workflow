// Lantern Hop prototype: throwaway (rule 2). Constants in code are fine in Phase 1.
// Loop and delta time: see docs/learn/0001-game-loop.md

const canvas = document.getElementById('game');
const ctx = canvas.getContext('2d');

const SPEED = 220; // pixels per second
const GROUND_Y = 332;
const player = { x: 100, y: GROUND_Y - 32, w: 24, h: 32 };

const keys = new Set();
addEventListener('keydown', (e) => keys.add(e.key));
addEventListener('keyup', (e) => keys.delete(e.key));

let last = performance.now();

function frame(now) {
  const dt = Math.min((now - last) / 1000, 0.1); // cap: no teleport after a paused tab
  last = now;

  if (keys.has('ArrowLeft')) player.x -= SPEED * dt;
  if (keys.has('ArrowRight')) player.x += SPEED * dt;
  player.x = Math.max(0, Math.min(canvas.width - player.w, player.x));

  ctx.fillStyle = '#111';
  ctx.fillRect(0, 0, canvas.width, canvas.height);
  ctx.fillStyle = '#555';
  ctx.fillRect(0, GROUND_Y, canvas.width, canvas.height - GROUND_Y);
  ctx.fillStyle = '#f5c542';
  ctx.fillRect(player.x, player.y, player.w, player.h);

  requestAnimationFrame(frame);
}

requestAnimationFrame(frame);
