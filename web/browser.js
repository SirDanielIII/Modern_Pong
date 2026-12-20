import createPong from './pong.mjs';
import { graphics } from './graphics.js';
import { audio } from './audio.js';

const canvas = document.querySelector('#game');
const status = document.querySelector('#status');

async function start() {
  const files = await (await fetch('assets.json')).json();
  const mixer = audio(files);
  const host = await graphics(canvas, files);
  host.sound = mixer.sound;
  host.id = name => {
    const id = files.indexOf(name);
    if (id < 0) throw Error('Missing game asset: ' + name);
    return id;
  };
  const game = await createPong({ host });
  game._setupGame();
  status.remove();

  const screens = ['', 'Welcome', 'Main menu', 'Controls', 'Settings', 'Playing', 'Game over', 'Paused'];
  const controls = {
    KeyW: 87, KeyS: 83, KeyA: 65, KeyD: 68, KeyC: 67, Slash: 47, Space: 32,
    ArrowLeft: 37, ArrowUp: 38, ArrowRight: 39, ArrowDown: 40,
  };
  const keys = new Set(), released = new Set();
  let x = 0, y = 0, click = false, anyKey = false;
  let screen = 0;

  // Preserve presses that begin and end between animation frames.
  canvas.addEventListener('keydown', event => {
    if (event.ctrlKey || event.metaKey || event.altKey || event.key === 'Tab') return;
    event.preventDefault();
    if (event.repeat) return;
    mixer.unlock();
    anyKey = true;
    const code = controls[event.code];
    if (!code || screen === 1) return;
    released.delete(code);
    keys.add(code);
    game._keyboard(code, 1);
  });
  canvas.addEventListener('keyup', event => {
    const code = controls[event.code];
    if (keys.has(code)) released.add(code);
  });

  function point(event) {
    const rect = canvas.getBoundingClientRect();
    x = Math.round((event.clientX - rect.left) * canvas.width / rect.width);
    y = Math.round((event.clientY - rect.top) * canvas.height / rect.height);
  }
  canvas.addEventListener('pointermove', point);
  canvas.addEventListener('pointerdown', event => {
    if (event.button !== 0) return;
    canvas.focus({ preventScroll: true });
    mixer.unlock();
    point(event);
    canvas.setPointerCapture(event.pointerId);
    click = true;
  });
  function unfocus() {
    click = anyKey = false;
    released.clear();
    keys.clear();
    game._unfocus();
  }
  canvas.addEventListener('blur', unfocus);
  window.addEventListener('blur', unfocus);
  document.addEventListener('visibilitychange', () => {
    if (document.hidden) { unfocus(); mixer.suspend(); }
    else if (screen > 1) mixer.unlock();
  });

  // Original movement and animation counters assume 60 updates per second.
  const step = 1000 / 60;
  let previous, elapsed = 0, pending = step;
  function animate(now) {
    pending += Math.min(3 * step, now - (previous ?? now));
    previous = now;
    while (pending >= step - 0.01) {
      const next = game._frame(Math.round(elapsed), x, y, click, anyKey);
      if (screen !== next) {
        screen = next;
        canvas.setAttribute('aria-label', 'Modern Pong — ' + screens[screen]);
        canvas.style.cursor = screen === 5 ? 'default' : 'pointer';
      }
      for (const code of released) {
        game._keyboard(code, 0);
        keys.delete(code);
      }
      released.clear();
      click = anyKey = false;
      pending -= step;
      elapsed += step;
    }
    requestAnimationFrame(animate);
  }
  // Embedding the game should not take keyboard focus away from the host page.
  if (window.self === window.top) canvas.focus({ preventScroll: true });
  requestAnimationFrame(animate);
}

start().catch(error => {
  console.error(error);
  status.firstElementChild.textContent = 'Could not load Modern Pong. Check the game files and reload.';
});
