"""Package a tested build using DEFLATE level 9 and verify every member."""
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile
import argparse
import json

ROOT = Path(__file__).resolve().parents[1]
DIST = ROOT / "web/dist"
OUT = ROOT / "releases/v1.1"
OUT.mkdir(parents=True, exist_ok=True)


def package(name, base, paths, prefix=""):
    target = OUT / name
    entries = {prefix + path.relative_to(base).as_posix(): path for path in sorted(paths)}
    with ZipFile(target, "w", compression=ZIP_DEFLATED, compresslevel=9) as archive:
        for key, path in entries.items():
            archive.write(path, key)
    with ZipFile(target) as archive:
        if archive.namelist() != list(entries):
            raise ValueError("Unexpected ZIP entries")
        for key, path in entries.items():
            if archive.getinfo(key).compress_type != ZIP_DEFLATED or archive.read(key) != path.read_bytes():
                raise ValueError(f"Verification failed: {key}")
    print(f"Verified {target.name}: {len(entries)} files, {target.stat().st_size:,} bytes")


parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("--web-only", action="store_true", help="Leave the Processing ZIP untouched")
if not parser.parse_args().web_only:
    project = [*ROOT.glob("*.pde"), ROOT / "README.md", ROOT / "docs/title-screen.png",
               *(ROOT / "data").glob("*.*")]
    package("Modern_Pong-v1.1.zip", ROOT, project, "Modern_Pong/")
site = [DIST / name for name in ("index.html", "assets.json", "browser.js", "graphics.js",
                                  "audio.js", "pong.mjs", "pong.wasm")]
site.extend(DIST / "data" / name for name in json.loads((DIST / "assets.json").read_text()))
package("Modern_Pong-v1.1-web.zip", DIST, site)
