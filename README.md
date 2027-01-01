# IA Apocalypse

WorldPainter map and a Forge 1.19.2 mod list for the two-day IA event.

- **Day 1 — PvE:** loot the island for guns, melee weapons and special items while zombies, hordes and other undead are live.
- **Day 2 — PvP:** battle royale with whatever you looted, last one standing.

## Quick start (Windows, no install needed)

1. Server host downloads `ia-apocalypse-server-1.0.0.zip` from Releases: https://github.com/aantonio7252/ia-apocalypse/releases/latest (328 MB; also kept locally at `dist/ia-apocalypse-server-1.0.0.zip`).
2. Unzip anywhere and double-click `start.bat`. The zip carries Forge 43.5.0, Java 17, the 21 server mods, and the world already upgraded to 1.19.2 with all 34 structures placed.
3. Wait for `Done` (1-2 min), then connect: `localhost` on that PC, `<LAN IP>:25565` on the same wifi, or a Tailscale/playit.gg address for remote players. Type `op <name>` and `whitelist add <name>` in the server window as needed.
4. Players download `ia-apocalypse-client-1.0.0.zip` (5.3 MB) from the same release, unzip it, and import `IA-Apocalypse-1.0.0.mrpack` in Prism Launcher / Modrinth App (it also carries the three shader packs and `oculus.properties` for manual installs). They can also import `packs/ia-apocalypse-1.0.0.mrpack` straight from this repo.

The multi-step server section below is the manual path (fresh world, run `/function ia:place_all` yourself).

## What's here

```
world/                 WorldPainter map: 5760 chunks, 1280 x 1152 box, island ~520 x 530, spawn 184 111 390
mods/                  manifest.json + shaderpacks.json (pinned versions, sha1) + MODLIST.md + installer scripts
packs/                 ia-apocalypse-1.0.0.mrpack — client pack for Prism Launcher / Modrinth App
datapack/ia_structures structure-placement datapack for the pre-generated island
extras/config/         oculus.properties (shaders on by default)
```

## Versions

- World: saved by WorldPainter as Minecraft 1.19 (level.dat DataVersion 3105). It loads in 1.19.2 and upgrades in place.
- Loader: Forge 1.19.2, build 43.5.0 (recommended). Java 17.

## Client

Option A — Prism Launcher or Modrinth App:

1. Add instance -> Import from file -> `packs/ia-apocalypse-1.0.0.mrpack`. The pack pins Forge 43.5.0, every mod version and the three shader packs, and enables Complementary Reimagined.
2. Join the server.

Option B — manual:

1. Create a Forge 1.19.2 (43.5.0) instance on Java 17.
2. Run `python mods/install_mods.py --side client --client-dir <instance>/minecraft/mods --shaders --shader-dir <instance>/minecraft/shaderpacks`.
3. Copy `extras/config/oculus.properties` to `<instance>/minecraft/config/`.
4. Join the server.

Everyone needs the same mod versions. The manifest is the source of truth.

## Server

1. Install a Forge 1.19.2 server, build 43.5.0, on Java 17.
2. Copy `world/` into the server folder and set `level-name=world` in `server.properties`.
3. Run `python mods/install_mods.py --side server --server-dir <server>/mods`.
4. Copy `datapack/ia_structures` into `<server>/world/datapacks/`.
5. Start the server (or `/reload` if it was already running).
6. In game as OP, or from the server console, run once:

```
/function ia:place_all
```

That places 34 buildings on the island: the spawn-side settlement (houses, shed, well, stall, gallows), the north farm cluster (barn, windmill, wheat farm, grain bin, horse pen), the bay-mouth lighthouse, old manor, chapel and graveyard, engineer/fire/pillager/nomad/farmer towers and lookouts, castle and house ruins, a campsite, stone pillars, a log ruin, a beach bar and a boat in the bay. Every placement was computed from the map's block data with /place template, so buildings sit on the real terrain surface (WorldPainter chunks lack vanilla-noise heightmaps) and leftover jigsaw blocks are cleared. The list is in `datapack/ia_structures/data/ia/functions/place_all.mcfunction`. Running the function again places a second copy.

`--side server` installs 21 mods and leaves out the client-only ones (Rubidium, EntityCulling, ImmediatelyFast, Oculus). Do not put client-only mods in the server `mods/` folder. Client gets 23 mods.

## Shaders

Oculus (Forge Iris) plus Rubidium are in the client list. Three shader packs are pinned in `mods/shaderpacks.json` and land in `shaderpacks/`:

- Complementary Reimagined r5.10.1 — default, enabled by `extras/config/oculus.properties`
- BSL 10.1.10
- Photon v1.4

Switch in Options > Video Settings > Shader Packs. The `oculus.properties` only sets the initial choice; the in-game menu overrides it.

## Mod list

See `mods/MODLIST.md` for what each mod does, its version, and which side it goes on. `mods/manifest.json` is the pinned list used by the installer and the `.mrpack`.
