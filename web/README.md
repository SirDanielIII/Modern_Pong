# Modern Pong web build

Run these commands from the repository root with Python 3, Node.js and an activated Emscripten SDK. The builder reads `EMSDK` and defaults to `C:\Tools\emsdk`.

```sh
python web/build.py
node web/test.mjs
python -m http.server 8759 --bind 127.0.0.1 --directory web
```

Open the [iframe preview](http://127.0.0.1:8759/preview.html) or [standalone game](http://127.0.0.1:8759/dist/). The main menu appears immediately. Click **Play Game** to start and enable audio. Both players need the same keyboard.

The builder converts the syntax used by the Processing tabs into a temporary C++ include. Emscripten compiles the same game loop and collision code to WebAssembly. The browser supplies Canvas drawing, the sketch's VLW font, keyboard and pointer events, and audio. New Processing APIs may need corresponding changes in the adapter.

After testing, run `python web/package.py` to generate and verify the Processing and web ZIPs under `releases/v1.1/` using DEFLATE level 9. Use `python web/package.py --web-only` to rebuild just the web ZIP. Deploy the contents of the web ZIP or `web/dist/` to a static host.
