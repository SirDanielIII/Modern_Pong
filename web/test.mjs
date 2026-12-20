// Smoke-test the compiled sketch with the browser's drawing and audio calls recorded.
import { readFileSync } from 'node:fs';
import { strict as assert } from 'node:assert';
import createGame from './dist/pong.mjs';

const read = path => readFileSync(new URL(path, import.meta.url));
const files = JSON.parse(read('dist/assets.json'));
assert.ok(!files.includes('Windows XP - Startup.wav'));
assert.doesNotMatch(read('dist/index.html').toString(), /Loading Modern Pong|press any key/i);
const images = files.map(file => {
  const data = read('dist/data/' + file);
  assert.ok(data.equals(read('../data/' + file)), 'Mismatched asset: ' + file);
  if (file.endsWith('.png')) return {width: data.readUInt32BE(16), height: data.readUInt32BE(20)};
});
const labels = [], paddles = [], sounds = [];
const game = await createGame({
  instantiateWasm(imports, ready) {
    const module = new WebAssembly.Module(read('dist/pong.wasm'));
    ready(new WebAssembly.Instance(module, imports), module);
  },
  host: {
    images,
    id(name) { assert.ok(files.includes(name), name); return files.indexOf(name); },
    sound(id, action) { if (action === 'trigger') sounds.push(files[id]); return false; },
    box(x, y, w) { if (w === 20 && (x === 180 || x === 1400)) paddles.push(y); },
    label(text, x, y, font) {
      assert.equal(files[font], 'Arcadepix-48.vlw');
      labels.push(text);
    },
    sprite() {}, circle() {}, line() {},
  },
});
let tick = 0;
function frame(x = 0, y = 0, pressed = false) {
  labels.length = paddles.length = 0;
  return game._frame(Math.round(tick++ * 1000 / 60), x, y, pressed);
}
function click(x, y, expected) {
  assert.equal(frame(x, y, true), expected);
  assert.equal(frame(), expected);
}
game._setupGame();
assert.equal(frame(), 2);
assert.deepEqual(labels, ['Play Game', 'Controls', 'Settings']);
assert.deepEqual(sounds, []);
click(350, 550, 3);
click(50, 50, 2);
click(350, 750, 4);
assert.ok(labels.includes('MODERN PONG v1.1 FULL RELEASE'));
click(50, 50, 2);
click(350, 350, 5);
for (let i = 0; i < 185; ++i) frame();
game._keyboard(87, 1);
game._keyboard(40, 1);
frame();
assert.deepEqual(paddles, [440, 460]);
game._keyboard(87, 0);
game._keyboard(40, 0);
game._keyboard(32, 1);
assert.equal(frame(), 7);
game._keyboard(32, 0);
click(785, 610, 4);
click(50, 50, 7);
assert.ok(labels.includes('ATTACK'));
click(800, 400, 5);
for (let i = 0; i < 70; ++i) frame();
game._unfocus();
assert.equal(frame(), 7);
click(800, 400, 5);
// Keep both paddles at the top so each serve can reach the opposite goal.
game._keyboard(87, 1);
game._keyboard(38, 1);
let state;
for (let i = 0; i < 6000 && state !== 6; ++i) state = frame();
assert.equal(state, 6);
assert.ok(labels.includes('GAME OVER') && labels.includes('7'));
assert.ok(sounds.includes('Stick Fight Death Sound.wav'));
game._keyboard(87, 0);
game._keyboard(38, 0);
click(1030, 725, 2);
click(350, 350, 5);
assert.ok(labels.includes('3'));
assert.deepEqual(paddles, [450, 450]);
console.log('Passed web assets, menus, two-player input, pause, scoring and rematch checks.');
