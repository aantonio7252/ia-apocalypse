# IA Apocalypse

WorldPainter map and a Forge 1.19.2 mod list for the two-day IA event.

- **Day 1 — PvE:** loot the island for guns, melee weapons and special items while zombies, hordes and other undead are live.
- **Day 2 — PvP:** battle royale with whatever you looted, last one standing.

## What's here

```
world/      WorldPainter map: 5760 chunks, 1280 x 1152 blocks, spawn 184 111 390
mods/       manifest.json (pinned versions + sha1), MODLIST.md, installer scripts
packs/      ia-apocalypse-1.0.0.mrpack — client pack for Prism Launcher / Modrinth App
```

## Versions

- World: saved by WorldPainter as Minecraft 1.19 (level.dat DataVersion 3105). It loads in 1.19.2 and upgrades in place.
- Loader: Forge 1.19.2, build 43.5.0 (recommended). Java 17.

## Client

Option A — Prism Launcher or Modrinth App:

1. Add instance -> Import from file -> `packs/ia-apocalypse-1.0.0.mrpack`. The pack pins Forge 43.5.0 and every mod version.
2. Join the server.

Option B — manual:

1. Create a Forge 1.19.2 (43.5.0) instance on Java 17.
2. Run `python mods/install_mods.py --side client --client-dir <instance>/minecraft/mods`.
3. Join the server.

Everyone needs the same mod versions. The manifest is the source of truth.

## Server

1. Install a Forge 1.19.2 server, build 43.5.0, on Java 17.
2. Copy `world/` into the server folder and set `level-name=world` in `server.properties`.
3. Run `python mods/install_mods.py --side server --server-dir <server>/mods`.
4. Start the server.

`--side server` installs 18 mods and leaves out the client-only ones (Rubidium, EntityCulling, ImmediatelyFast, Oculus). Do not put client-only mods in the server `mods/` folder. Client gets 21.

## Mod list

See `mods/MODLIST.md` for what each mod does, its version, and which side it goes on. `mods/manifest.json` is the pinned list used by the installer and the `.mrpack`.
