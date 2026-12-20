# Modern Pong

My take on *Pong* for Grade 10 Introduction to Computer Science (ICS2O1-01, **2019–2020**). I made it in Processing for two people sharing one keyboard.

(Apparently Grade 10 me thought the one thing Pong was missing was Communism Mode.)

<p align="center">
  <img src="docs/title-screen.png" width="680" alt="Modern Pong title screen with Play Game, Controls and Settings buttons against a purple and red sky">
</p>

## How to play

Press any key, then use the mouse to pick **Play Game**. After a three-second countdown, get the ball past the other player's paddle. **First to 7 wins.**

| Action | Player 1 (left) | Player 2 (right) |
| --- | --- | --- |
| Move up / down | W / S | ↑ / ↓ |
| Attack | D | ← |
| Defend | A | → |
| Pause | Space | Space |

Hit near the centre of your paddle for a straight return or closer to either end for a steeper shot.

Once your power bar passes the yellow line, hold **Defend** to make your paddle taller and faster. Let the bar fill to the green line and you can spend it all on **Attack** to teleport the ball to a random height.

Open **Settings** from the main menu or while paused to pick one of four soundtracks, turn off power-ups or switch from **Normal Mode** to **God Mode**. God Mode speeds up the ball and both paddles and makes defence use less power.

<details>
<summary>The assignment let us hide one cheat</summary>

Press <kbd>C</kbd> or <kbd>/</kbd> while the scores are different to bring the losing player level with the leader. The two of you share one use per match.

</details>

## Embed the game on a website

The web build runs the Processing game logic in WebAssembly. The 1600 × 900 court scales to fit the iframe. Click inside the game to enable sound and keyboard input. If the game loses focus during a rally, it pauses automatically.

Extract the [v1.1 web ZIP](https://github.com/SirDanielIII/Modern_Pong/releases/download/v1.1/Modern_Pong-v1.1-web.zip) into `/games/modern-pong/` on your site, or copy the contents of `web/dist/` there after building locally. Keep `index.html` at the root of that folder alongside `data/`. Serve `.wasm` as `application/wasm` and both `.js` and `.mjs` as JavaScript.

```html
<iframe
  title="Modern Pong"
  src="/games/modern-pong/"
  allow="autoplay"
  style="display:block;width:100%;aspect-ratio:16/9;border:0">
</iframe>
```

### Build and preview

Clone this repository or extract the [v1.1 source code](https://github.com/SirDanielIII/Modern_Pong/archive/refs/tags/v1.1.zip) to get the web build scripts. With Python 3 installed and the Emscripten SDK activated, run these commands from the project folder.

```powershell
python web/build.py
python -m http.server 8759 --bind 127.0.0.1 --directory web
```

Open the [iframe preview](http://127.0.0.1:8759/preview.html) or the [standalone game](http://127.0.0.1:8759/dist/). With Node.js installed, run `node web/test.mjs` in a second terminal to check the assets, menus, two-player controls, pause, scoring and rematch.

## Run the Processing game (v1.1)

1. Extract the [v1.1 Processing project](https://github.com/SirDanielIII/Modern_Pong/releases/download/v1.1/Modern_Pong-v1.1.zip) or use the sketch on `master`. Keep the `.pde` files and the `data/` folder together in `Modern_Pong/`.
2. Open [Processing](https://processing.org/download) **3.5.4** in Java mode. Go to **Sketch → Import Library → Add Library…** and install **Minim** for audio.
3. Open [Modern_Pong.pde](Modern_Pong.pde) and press **Run**. The game opens in a 1600 × 900 window.

The [original v1.01 project](https://github.com/SirDanielIII/Modern_Pong/releases/tag/v1.01) is also available if you want to play the version I made in Grade 10.
