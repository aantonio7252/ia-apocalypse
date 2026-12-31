# IA Apocalypse mod list

Minecraft 1.19.2, Forge 43.5.0. Versions are pinned in `manifest.json`; run `python mods/install_mods.py` to fetch them, or import `packs/ia-apocalypse-1.0.0.mrpack`.

25 mods: client gets 23, server gets 21 (19 shared). Client-only: entityculling, immediatelyfast, rubidium, oculus. Server-only: alternate-current, moogs-voyager-structures. Client-only mods never go in the server `mods/` folder.

## Performance

| Mod | Version | Client | Server | What it does |
|---|---|---|---|---|
| [Alternate Current](https://modrinth.com/mod/alternate-current) | forge-mc1.19-1.7.0 | - | yes | Rewrites redstone dust updates to cut server CPU spikes. |
| [Canary](https://modrinth.com/mod/canary) | mc1.19.2-0.3.3 | yes | yes | Lithium-style game-logic optimizations (chunk ticking, mob AI, pathfinding). Biggest TPS win. |
| [Entity Culling](https://modrinth.com/mod/entityculling) | 1.6.1 | yes | - | Skips rendering entities and block entities hidden behind blocks. Client only. |
| [FerriteCore](https://modrinth.com/mod/ferrite-core) | 5.0.3-forge | yes | yes | Cuts block-state and model memory use: lower RAM, faster startup. |
| [ImmediatelyFast](https://modrinth.com/mod/immediatelyfast) | 1.4.0+1.19.2-forge | yes | - | Batches immediate-mode rendering (HUD, entities). Client only. |
| [ModernFix](https://modrinth.com/mod/modernfix) | 5.18.1+mc1.19.2 | yes | yes | Faster startup, dynamic resources, memory fixes; keeps a modded server/client lean. |
| [Rubidium](https://modrinth.com/mod/rubidium) | 0.6.2c | yes | - | Sodium-class renderer for Forge: the big FPS gain. Client only. |
| [Saturn](https://modrinth.com/mod/saturn) | 0.1.4 | yes | yes | Reduces memory allocations in hot paths (GC pressure). |
| [Starlight (Forge)](https://modrinth.com/mod/starlight-forge) | 1.1.1+1.19 | yes | yes | Replaces the vanilla lighting engine: faster chunk gen and lighting. |
| [Oculus](https://modrinth.com/mod/oculus) | 1.19.2-1.6.9a | optional | - | Iris port for Forge shader support, pairs with Rubidium. Optional. Client only. |

## Combat

| Mod | Version | Client | Server | What it does |
|---|---|---|---|---|
| [[TaCZ] Timeless and Classics Zero](https://modrinth.com/mod/timeless-and-classics-zero) | 1.1.4-hotfix2 | yes | yes | TaCZ gun framework: rifles, pistols, snipers, attachments, reloads, ammo, gun bench. The gunplay core for both days. |
| [Better Combat](https://modrinth.com/mod/better-combat) | 1.7.1+1.19-forge | yes | yes | Weapon swing animations, combos, dual wielding, reach. Melee feel. |
| [Combat Roll](https://modrinth.com/mod/combat-roll) | 1.1.5+1.19-forge | yes | yes | Dodge roll on R (4s cooldown, costs hunger). I-frames are off by default; turn them on in config/combatroll/server.json5. |
| [Simply Swords](https://modrinth.com/mod/simply-swords) | 1.47.0-1.19.2 | yes | yes | ~50 weapons with special abilities (swords, knives, hammers, staffs) that drop in loot. |

## Monsters

| Mod | Version | Client | Server | What it does |
|---|---|---|---|---|
| [The Graveyard (Forge)](https://modrinth.com/mod/the-graveyard-forge) | 2.5.2 | yes | yes | Graveyard structures, undead mobs and bosses with loot. Town/ruin POIs for day 1 looting. |
| [The Hordes](https://modrinth.com/mod/the-hordes) | 1.19.2-1.5.4 | yes | yes | Horde nights (waves of zombies from midnight to morning) plus optional zombie infection (curable with a golden apple). Day 1 PvE pressure. |

## Structures

| Mod | Version | Client | Server | What it does |
|---|---|---|---|---|
| [MVS - Moog's Voyager Structures](https://modrinth.com/mod/moogs-voyager-structures) | 4.1.2-1.19.2-forge | - | yes | 128 vanilla-style structures: barn, farm buildings, houses, ruins, towers, campsites, banners, windmill. |
| [Structory](https://modrinth.com/mod/structory) | 1.3.1a | yes | yes | Atmospheric structures and ruins: abandoned chapel, old manor, graveyards, forest ruins, camps. |
| [Structory: Towers](https://modrinth.com/mod/structory-towers) | 1.0.2 | yes | yes | Biome-themed towers: lighthouse, firetower, engineer tower, outposts, lookouts. |

## Libraries (auto-required)

| Mod | Version | Client | Server | What it does |
|---|---|---|---|---|
| [Architectury API](https://modrinth.com/mod/architectury-api) | 6.6.92+forge | yes | yes | Multi-loader API library (Combat Roll). |
| [Atlas Lib](https://modrinth.com/mod/atlas-lib) | 1.19.2-1.1.6 | yes | yes | Shared library for The Hordes. |
| [Cloth Config API](https://modrinth.com/mod/cloth-config) | 8.3.164+forge | yes | yes | Config library (Mojang/Forge config screens). |
| [Geckolib](https://modrinth.com/mod/geckolib) | 3.1.40 | yes | yes | Entity animation engine (TaCZ, Graveyard). |
| [playerAnimator](https://modrinth.com/mod/playeranimator) | 1.0.2-forge | yes | yes | Player animation library (Better Combat). |
| [Patchouli](https://modrinth.com/mod/patchouli) | 1.19.2-77-forge | yes | yes | In-game guide book backend; Simply Swords hands players its weapon guide through Patchouli on first join. |

## Shader packs (client, `shaderpacks/`)

| Pack | Version | Notes |
|---|---|---|
| [Complementary Shaders - Reimagined](https://modrinth.com/shader/complementary-reimagined) (default) | r5.10.1 | Default. Atmospheric lighting, soft fog, water and sky tuned for survival builds. |
| [BSL Shaders](https://modrinth.com/shader/bsl-shaders) | 10.1.10 | Brighter, saturated look with strong water reflections. |
| [Photon Shaders](https://modrinth.com/shader/photon-shader) | v1.4 | Realistic sky/atmosphere and detailed lighting; heavier than the other two. |

Oculus is the shader loader (already in the client list). The mrpack places the packs and an `oculus.properties` that enables Complementary Reimagined on first launch. Switch in Options > Video Settings > Shader Packs.

## Notes

- **Structures on the island:** the map is pre-generated, so modded structures will not generate in the existing chunks by themselves. Run the placement datapack once (see README) to put barns, ruins, lighthouse, town cluster and towers on the island. The mods still add their structures to any new chunks generated around the map.
- **TaCZ guns** need a Gun Smith Table (`tacz:gun_smith_table`) and ammo crafting; default guns are in the jar. Extra gun packs go in `config/tacz/custom/` (client and server) and reload with `/tacz reload`.
- **The Graveyard** structures only generate in new chunks; its natural undead spawns and horde events work anywhere on the island.
- **The Hordes** runs horde nights from midnight to morning and can infect players hit by zombies (cured with a golden apple by default). Both are config toggles.
- **Combat Roll** is bound to `R`; invulnerability frames are off by default and live in `config/combatroll/server.json5` if you want them for Day 2.
- **Oculus** is optional (shaders only; pairs with Rubidium). The installer includes it unless `--skip-optional` is passed.
- **Patchouli** is there so Simply Swords can give its weapon guide book on first join.

## Verified 1.19.2 alternatives (not installed)

| Mod | Version | Needs | Fit |
|---|---|---|---|
| [Mutant Monsters](https://modrinth.com/mod/mutant-monsters) | v4.0.6-1.19.2-Forge | Puzzles Lib v4.4.3-1.19.2-Forge | Naturally spawning mini-boss mutants; swap in for The Hordes or add alongside |
| [Apocalypse Now](https://modrinth.com/mod/apocalypse-now) | 3.0.5 | Curios 1.19.2-5.1.6.4 | Roaming infected, bleeding/zombification mechanics (config toggles), decayed world props |
| [The Man From The Fog](https://modrinth.com/mod/the-man-from-the-fog) | 1.3 | GeckoLib (already in list) | Stalking horror mob; PvE only, distracting on Day 2 |
| [Epic Fight](https://modrinth.com/mod/epic-fight) | 19.5.26 | - | Full melee animation/boss combat overhaul; replaces Better Combat, do not run both |
| [Philips Ruins](https://modrinth.com/mod/philips-ruins) | 1.19.2-10.8 | - | 190 ancient ruin variants with loot tables; heavier ruin spam than Structory |
| [When Dungeons Arise](https://modrinth.com/mod/when-dungeons-arise) | 2.1.56-1.19.2 | Cloth Config (already in list) | Big fantasy dungeons, airships, palaces; less vanilla-apocalypse |
