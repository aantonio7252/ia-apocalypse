#!/usr/bin/env python3
"""Build the client .mrpack from manifest.json + shaderpacks.json into packs/."""
import json
import zipfile
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
manifest = json.loads((REPO / "mods" / "manifest.json").read_text(encoding="utf-8"))
shaders = json.loads((REPO / "mods" / "shaderpacks.json").read_text(encoding="utf-8"))["shaderpacks"]

files = []
for m in manifest["mods"]:
    client_env = "optional" if m["optional"] else m["client"]
    files.append({
        "path": f"mods/{m['filename']}",
        "hashes": {"sha1": m["sha1"], "sha512": m["sha512"]},
        "env": {"client": client_env, "server": m["server"]},
        "downloads": [m["url"]],
        "fileSize": m["size"],
    })
for s in shaders:
    files.append({
        "path": f"shaderpacks/{s['filename']}",
        "hashes": {"sha1": s["sha1"], "sha512": s["sha512"]},
        "env": {"client": "required", "server": "unsupported"},
        "downloads": [s["url"]],
        "fileSize": s["size"],
    })

index = {
    "formatVersion": 1,
    "game": "minecraft",
    "versionId": manifest["version"],
    "name": manifest["pack"],
    "summary": "Performance, combat, monster and structure mods plus shaders for the IA two-day event (Day 1 PvE looting, Day 2 PvP battle royale).",
    "files": files,
    "dependencies": {"minecraft": manifest["minecraft"], "forge": manifest["forge_version"]},
}

out = REPO / "packs" / f"ia-apocalypse-{manifest['version']}.mrpack"
out.parent.mkdir(parents=True, exist_ok=True)
with zipfile.ZipFile(out, "w", zipfile.ZIP_DEFLATED) as z:
    z.writestr("modrinth.index.json", json.dumps(index, indent=2) + "\n")
    overrides = REPO / "extras"
    for p in sorted(overrides.rglob("*")):
        if p.is_file():
            z.write(p, "overrides/" + p.relative_to(overrides).as_posix())
print(f"wrote {out} ({out.stat().st_size} bytes, {len(files)} files, overrides from extras/)")
