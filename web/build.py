"""Compile Modern Pong's Processing tabs and stage a static browser build."""
import json
import os
from pathlib import Path
import re
import shutil
import subprocess

WEB = Path(__file__).resolve().parent
ROOT = WEB.parent
DIST = WEB / "dist"


def convert(tab):
    source = tab.read_text(encoding="utf-8")
    source = re.sub(r"^import .*?;", "", source, flags=re.M)
    source = source.replace("final int ", "const int ")
    source = source.replace("boolean[] keys;", "bool keys[10];")
    source = source.replace("keys=new boolean[10];", "")
    source = source.replace("minim = new Minim(this);", "")
    # Processing permits fields and functions to share names.
    source = re.sub(r"(?<!\.)\b(keyPressed|pause)\(", r"on_\1(", source)
    source = re.sub(r'("[^"\n]*"|//[^\n]*)|\b(\d+\.\d+)\b',
                    lambda m: m[1] or m[2] + "f", source)
    if tab.name == "Modern_Pong.pde":
        source = source.replace("if (keyPressed == true)", "if (keyPressed || mousePressed)")
        # Play the startup cue after the browser receives a gesture.
        source = source.replace("Startup.trigger();", "")
        source = source.replace("StartScreen ();", "StartScreen ();\n    if (keyPressed || mousePressed) Startup.trigger();")
        # Let the browser display Get Ready before the first resumed step.
        source = source.replace("delay(1000);", "")
    if tab.name == "Pause.pde":
        source = source.replace("Ppause = true;", "delay(1000);")
    if tab.name == "Start_Screen.pde":
        source = source.replace("Press Any Key To Continue", "Click or Press Any Key To Continue")
        source = source.replace("textSize(75)", "textSize(54)")
    return f'#line 1 "{tab.name}"\n{source}\n'


def main():
    sdk = Path(os.environ.get("EMSDK", r"C:\Tools\emsdk"))
    empp = sdk / "upstream/emscripten" / ("em++.exe" if os.name == "nt" else "em++")
    (WEB / ".build").mkdir(exist_ok=True)
    tabs = sorted(ROOT.glob("*.pde"), key=lambda p: (p.stem != "Modern_Pong", p.name))
    source = "".join(convert(p) for p in tabs)
    (WEB / ".build/sketch.inc").write_text(source, encoding="utf-8")
    DIST.mkdir(exist_ok=True)
    subprocess.run([str(empp), "game.cpp", "-I.build", "-std=c++17", "-O2", "--no-entry",
                    "-sENVIRONMENT=web", "-sMODULARIZE", "-sEXPORT_ES6", "-sFILESYSTEM=0",
                    "-o", "dist/pong.mjs"], cwd=WEB, check=True)

    # Copy exactly the images, font and sounds the sketch actually loads.
    names = sorted(set(re.findall(r'\bload(?:Image|Font|File|Sample)\("([^"]+)"', source)))
    (DIST / "data").mkdir(exist_ok=True)
    for name in names:
        shutil.copy2(ROOT / "data" / name, DIST / "data" / name)
    (DIST / "assets.json").write_text(json.dumps(names, indent=2), encoding="utf-8")
    for name in ["index.html", "browser.js", "graphics.js", "audio.js"]:
        shutil.copy2(WEB / name, DIST / name)
    print(f"Built {DIST} with {len(names)} assets")


if __name__ == "__main__":
    main()
