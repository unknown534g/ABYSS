# ABYSS - Project State

**Purpose:** record what is known to exist, separate from planned work.

**Evidence note:** this snapshot is based on the latest project details and Claude/Roblox Studio reports shared in the conversation. It is not a live inspection of the current Roblox Studio session. Re-check the place before relying on any detail that may have changed.

## Roblox experience

- Experience/place name: ABYSS
- Place ID: `133167205383260`
- Game ID: `10790568813`
- Roblox Studio and Claude Desktop are installed.
- Roblox Studio MCP was previously enabled through Studio's MCP server settings.
- The user confirmed the Team Create account `faridanour` is their own account.

## Known project structure and scripts

Previously observed or reported:
- `Workspace.Terrain`
- `Workspace.Lobby` (original lobby structure)
- `Workspace.Camera`
- `ServerStorage.LobbyBackups.Lobby_Backup_v1` (reported backup containing 134 parts)
- `ServerStorage.LightingBackup_v1` (reported backup of lighting and terrain-water settings)
- `Prototype_Shallows` at approximately `(600, 0, 0)`
- `Workspace.CoralAssets.ABYSS_CoralRocks_Split` (reported imported mesh asset with eight MeshParts)
- Server script named `Main`
- Client script named `Main`
- Shared configuration module `Shared.Config`
- StreamingEnabled was reported as enabled.

Reconfirm names and locations in Studio before editing. The above is a recorded snapshot, not a guarantee of the current live hierarchy.

## Existing lobby

The previously described lobby contained:
- Structure: floor, stairs, terraces, facades, and ABYSS arch.
- Dome: glass dome and ribs.
- Plaza: compass and SpawnLocation.
- Portals: six portal/sign groupings for Diving, Creature, Trading, Social, Skill, and Equipment.

An older circular lobby and bridges were reportedly preserved in `ServerStorage.LobbyBackups.Lobby_Backup_v1`. The final polished lobby prototype had **not** been completed in the latest shared report.

## Shallows prototype

A prototype named `Prototype_Shallows` was reported around 80 x 80 studs, centered near `(600, 0, 0)`, and included:
- Sand seabed with a winding channel.
- Rocky basin edge and rock formations.
- A submerged tunnel or arch-cove feature.
- Terrain water.
- Around 24 rock/coral meshes in formations.
- 32 temporary parts named `BLOCKOUT_Kelp`.
- Transparent light-ray elements, floating particles, and bubble effects.

Some of these were described as temporary blockout or experimental work. In particular, `BLOCKOUT_Kelp` parts are not final art and should be replaced with suitable optimized meshes after inspection.

## Coral-rock asset

Previously reported Blender/Roblox asset work:
- Four low-poly rock forms were made, with separate rock and coral geometry.
- Uploaded asset: `105876385943461`, named `ABYSS_CoralRocks_Split`.
- The asset was reported as approved.
- Eight MeshParts were reported under `Workspace.CoralAssets.ABYSS_CoralRocks_Split`.
- An older asset ID `139970305808964` was explicitly left untouched.
- A local FBX was previously exported, but local files must be checked on the actual development machine before assuming they still exist.

## Lighting and audio

Previously reported experimental lighting included:
- Brightness around 2.2.
- A lighter turquoise atmosphere and reduced haze compared with the earlier darker setup.
- Atmosphere density around 0.22.
- Reduced SunRays and Bloom.
- DepthOfField temporarily disabled.
- Turquoise terrain water with transparency around 0.75.

These are experimental values, not final approved settings. The earlier setup had ClockTime 14, Brightness 3, Sky, SunRays, Bloom, DepthOfField, ColorCorrection, and Atmosphere. SoundService was previously reported empty.

## Latest known implementation status

The latest user-shared Claude report said that its most recent run did not make project changes because Roblox Studio tools were unavailable. It reported:
- No new scripts written in that run.
- No new Studio objects created in that run.
- No new assets uploaded in that run.
- No save or publish performed in that run.
- The existing Shallows prototype and backups remained the last known baseline.
- The lobby prototype was still outstanding.

This may be out of date. Verify the current Studio session before continuing.

## Confirmed gaps in the recorded snapshot

The following were not reported as finished:
- A polished final lobby prototype.
- A complete capture-and-return gameplay loop.
- Final creature models and behaviors.
- Complete zone content for all six regions.
- Production-ready inventory, skills, equipment, shops, quests, trading, and UI.
- Complete persistence and server-side validation.
- Full mobile and multiplayer testing.
- Final audio and release polish.

## Safety and change control

- Preserve `Lobby_Backup_v1` and `LightingBackup_v1`.
- Inspect the place and current backups before modifying or replacing anything.
- Never publish the experience, delete backups, or upload additional assets without explicit approval.
- Update this file after every meaningful verified implementation change. Record what was actually tested.
