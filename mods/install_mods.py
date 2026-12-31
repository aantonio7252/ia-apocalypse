#!/usr/bin/env python3
"""Download the pinned IA Apocalypse mods (and optionally shaderpacks) from Modrinth.

    python mods/install_mods.py                     # client-mods/ + server-mods/
    python mods/install_mods.py --side server --server-dir "C:/mc/server/mods"
    python mods/install_mods.py --side client --client-dir "%APPDATA%/.minecraft/mods"
    python mods/install_mods.py --shaders           # also fetch shaderpacks/ (client)
    python mods/install_mods.py --skip-optional     # leave out Oculus (optional)

Every file is checked against the sha1 and size in manifest.json / shaderpacks.json.
Stdlib only; Python 3.8+.
"""
import argparse
import hashlib
import json
import sys
import urllib.request
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parent
UA = "ia-apocalypse-mod-installer/1.0"


def sha1_of(path: Path) -> str:
    h = hashlib.sha1()
    with open(path, "rb") as f:
        for block in iter(lambda: f.read(1 << 20), b""):
            h.update(block)
    return h.hexdigest()


def fetch(mod: dict, dest_dir: Path) -> str:
    dest = dest_dir / mod["filename"]
    if dest.exists() and dest.stat().st_size == mod["size"] and sha1_of(dest) == mod["sha1"]:
        return "ok (already present)"
    dest_dir.mkdir(parents=True, exist_ok=True)
    tmp = dest.with_suffix(dest.suffix + ".part")
    req = urllib.request.Request(mod["url"], headers={"User-Agent": UA})
    with urllib.request.urlopen(req, timeout=120) as r, open(tmp, "wb") as f:
        while True:
            block = r.read(1 << 20)
            if not block:
                break
            f.write(block)
    if tmp.stat().st_size != mod["size"] or sha1_of(tmp) != mod["sha1"]:
        tmp.unlink()
        raise RuntimeError(f"{mod['filename']}: download check failed (size/sha1 mismatch)")
    tmp.replace(dest)
    return "downloaded"


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--side", choices=("client", "server", "both"), default="both")
    ap.add_argument("--client-dir", type=Path, default=REPO / "client-mods")
    ap.add_argument("--server-dir", type=Path, default=REPO / "server-mods")
    ap.add_argument("--skip-optional", action="store_true", help="skip mods marked optional (Oculus)")
    ap.add_argument("--shaders", action="store_true", help="also download the pinned shaderpacks")
    ap.add_argument("--shader-dir", type=Path, default=REPO / "shaderpacks")
    args = ap.parse_args()

    manifest = json.loads((HERE / "manifest.json").read_text(encoding="utf-8"))
    targets = []
    if args.side in ("client", "both"):
        targets.append(("client", args.client_dir))
    if args.side in ("server", "both"):
        targets.append(("server", args.server_dir))

    failures = 0
    for side, out_dir in targets:
        picked = [m for m in manifest["mods"]
                  if m[side] != "unsupported" and not (args.skip_optional and m["optional"])]
        print(f"[{side}] {out_dir}: {len(picked)} mods")
        for m in picked:
            try:
                status = fetch(m, out_dir)
                print(f"  {status:22} {m['filename']}")
            except Exception as exc:  # keep going, report at the end
                failures += 1
                print(f"  FAILED                 {m['filename']}: {exc}", file=sys.stderr)

    if args.shaders:
        shaders = json.loads((HERE / "shaderpacks.json").read_text(encoding="utf-8"))["shaderpacks"]
        print(f"[shaders] {args.shader_dir}: {len(shaders)} packs")
        for s in shaders:
            try:
                status = fetch(s, args.shader_dir)
                print(f"  {status:22} {s['filename']}")
            except Exception as exc:
                failures += 1
                print(f"  FAILED                 {s['filename']}: {exc}", file=sys.stderr)

    if failures:
        print(f"{failures} download(s) failed", file=sys.stderr)
        return 1
    print("done")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
