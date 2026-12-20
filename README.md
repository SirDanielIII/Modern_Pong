# Modern Pong v1.1

Two players share one keyboard. Get the ball past your opponent's paddle to score. **First to 7 wins.**

[Download the Processing project](https://github.com/SirDanielIII/Modern_Pong/releases/download/v1.1/Modern_Pong-v1.1.zip) · [Download the web build](https://github.com/SirDanielIII/Modern_Pong/releases/download/v1.1/Modern_Pong-v1.1-web.zip)

<img src="data/Pong%20Title%20Page.png" alt="Modern Pong title screen by Sir Daniel III" width="560">

Daniel Zhuo (Sir Daniel III) built Modern Pong in Processing for Grade 10 Introduction to Computer Science (ICS2O1-01) in the 2019–2020 school year. The assignment called for a two-player game with adjustable speed, music, sound effects and a final scoreboard. This version adds power-ups that let you spend your charge on a bigger paddle or save it to teleport the ball.

## Run the game

1. Install [Processing](https://processing.org/download) and select **Java** mode.
2. Open Processing's library manager, search for **Minim** and install it for audio playback.
3. Clone this repository or extract the ZIP into a folder named `Modern_Pong`. Keep all the `.pde` files and the `data/` folder together.
4. Open [Modern_Pong.pde](Modern_Pong.pde) in Processing and click **Run**. The game opens in a 1600 × 900 window.
5. Press any key at the title screen, then click **Play Game**. The first serve follows a three-second countdown.

## Embed on a website

Extract the web ZIP into a static directory such as `/games/modern-pong/`. Keep `index.html` and the `data/` folder together. Serve the files over HTTP or HTTPS with `.wasm` as `application/wasm` and `.mjs` as JavaScript.

```html
<iframe src="/games/modern-pong/" title="Modern Pong" allow="autoplay"
        style="display:block;width:100%;aspect-ratio:16/9;border:0"></iframe>
```

Click inside the game to focus the keyboard and enable audio. The browser build pauses a live rally when it loses focus. To rebuild from the Processing tabs, see the [web build instructions](https://github.com/SirDanielIII/Modern_Pong/blob/v1.1/web/README.md).

## Controls

| Action | Player 1 · Left (red) | Player 2 · Right (blue) |
| --- | :---: | :---: |
| Move up | W | ↑ |
| Move down | S | ↓ |
| Attack | D | ← |
| Defend | A | → |

Hit near the centre of your paddle for a straight return. Aim closer to the top or bottom for a steeper shot. A ball that lands on the narrow top or bottom edge bounces vertically and can still get past you.

Press **Space** to pause. Use the mouse to select **Return To Game**, view the controls, change settings or quit to the main menu.

## Power-ups

Each player has a power bar that fills during play. Watch the markers on your side of the court.

- **Yellow — Defend.** Once the bar passes yellow, hold Defend to make your paddle taller and faster. This drains the bar.
- **Green — Attack.** When the bar fills, press Attack to teleport the ball to a random height without changing its horizontal position. This empties the bar.

## Match settings

Open **Settings** from the main menu or while paused. **Normal Mode** starts with power-ups enabled. For a faster match, try **God Mode**, which speeds up the ball and both paddles and makes defence use less power. You can also disable power-ups in either mode.

Choose from four soundtracks — **Modern Pong**, **Epic Soundtrack**, **Meme Soundtrack** and **Communism Mode**. The soundtrack also changes how the ball looks.

<details>
<summary>Secret from the original assignment</summary>

The rubric allowed one hidden cheat per match. While the scores are different, press <kbd>C</kbd> or <kbd>/</kbd> to bring the trailing player level with the leader. Both players share that one use.

</details>
