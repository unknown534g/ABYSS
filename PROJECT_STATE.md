# ABYSS - Project State

**Purpose:** record what is known to exist, separate from planned work.

**Latest verification:** 2026-12-20. The following live-place findings were reported by Claude after read-only Roblox Studio MCP inspections. Place ID `133167205383260` was confirmed in Edit mode. No changes were made during these inspections.

**Evidence note:** the live hierarchy and the specific properties/code described below were checked or reported in the latest inspections. The contents of `StarterPlayerScripts.Main`, `ReplicatedStorage.Shared.Config`, `ReplicatedStorage.Remotes`, and `StarterGui.MainHUD` have not yet been inspected. Verify those before editing or relying on their contents.

## Roblox experience

- Experience/place name: ABYSS
- Place ID: `133167205383260`
- Game ID: `10790568813`
- Roblox Studio and Claude Desktop are installed.
- Roblox Studio MCP is connected and was able to perform read-only inspections of the live place.
- The user confirmed the Team Create account `faridanour` is their own account.
- Latest inspections were in Edit mode.
- No changes were made during the inspections.

## Verified live Workspace structure (2026-12-20)

Top-level Workspace items reported:
- `Workspace.CoralAssets`
- `Workspace.Terrain`
- `Workspace.Lobby`
- `Workspace.Prototype_Shallows`
- `Workspace.Camera`

Other verified properties:
- `StreamingEnabled = true`.
- Baseplate is absent, consistent with the earlier approved deletion.
- The Lobby contains 161 parts.
- `Lobby` contains `Structure`, `Dome`, `Plaza`, and `Portals`.
- The SpawnLocation is inside `Lobby.Plaza`.

### Lobby details

Previously described and now confirmed at the top-level group level:
- `Structure`: floor, stairs, terraces, facades, and ABYSS arch.
- `Dome`: glass dome and ribs.
- `Plaza`: includes the SpawnLocation and compass.
- `Portals`: six portal/sign groupings for Diving, Creature, Trading, Social, Skill, and Equipment.

The older circular lobby and bridges remain preserved in `ServerStorage.LobbyBackups.Lobby_Backup_v1` (134 parts). A polished replacement lobby prototype has not been built. No `Prototype_Lobby` exists.

## Shallows prototype

A prototype named `Prototype_Shallows` was reported around 80 x 80 studs, centered near `(600, 0, 0)`. The latest inspection confirmed these children:
- `RockFormations`
- `CoralFormations`
- `Effects`
- `BLOCKOUT_Kelp` (32 temporary blockout kelp parts)

Previously reported environment details:
- Sand seabed with a winding channel.
- Rocky basin edge and rock formations.
- A submerged tunnel or arch-cove feature.
- Terrain water.
- Around 24 rock/coral meshes in formations.
- Transparent light-ray elements, floating particles, and bubble effects.

The 32 `BLOCKOUT_Kelp` parts are temporary blockout, not final art. They should be replaced with suitable optimized stylized meshes after the intended design and asset workflow are agreed.

## Coral assets

The latest inspection confirmed `Workspace.CoralAssets` contains:
- `ABYSS_CoralRocks_Split` (8 MeshParts).
- The older `ABYSS_CoralRocks` asset, which is still present.

Previously reported Blender/Roblox asset work:
- Four low-poly rock forms were made, with separate rock and coral geometry.
- Uploaded asset: `105876385943461`, named `ABYSS_CoralRocks_Split`.
- The asset was reported as approved.
- An older asset ID `139970305808964` was explicitly left untouched.
- A local FBX was previously exported, but local files must be checked on the actual development machine before assuming they still exist.

Do not delete or replace either coral asset without inspecting dependencies and obtaining approval.

## ServerStorage and backups

The latest inspection confirmed:
- `ServerStorage.LobbyBackups`
  - `Lobby_Backup_v1` (134 parts).
- `ServerStorage.LightingBackup_v1`
  - `Effects`
  - `LightingProperties`
  - `TerrainWater`
  - `TerrainMaterialColors`
- `ServerStorage.Templates` exists and is empty (0 children and 0 descendants), according to Claude's read-only inspection on 2026-12-20. It is currently an empty scaffold; no templates exist in it.

Preserve all backups. Do not delete `Templates` unless its use and dependencies have been checked again and the owner explicitly approves deletion.

## Scripts, services, remotes, and UI

The latest inspection confirmed these instances exist:
- `ServerScriptService.Main`
- `ServerScriptService.Services`
- `StarterPlayerScripts.Main` (LocalScript)
- `ReplicatedStorage.Shared.Config`
- `ReplicatedStorage.Remotes`
- `StarterGui.MainHUD`

Further read-only inspection on 2026-12-20 reported:
- `ServerScriptService.Services` is empty (0 children).
- `ServerScriptService.Main` is an enabled Script. Its full reported source is:

```lua
local Config = require(game:GetService("ReplicatedStorage").Shared.Config)
print(Config.GameName .. " server started, v" .. Config.Version)
```

This server script currently only requires the shared configuration and prints a startup message. It does not start services or handle players, remotes, or saving.

The contents of `StarterPlayerScripts.Main`, `ReplicatedStorage.Shared.Config`, `ReplicatedStorage.Remotes`, and `StarterGui.MainHUD` have not yet been inspected. Do not assume what code or functionality they contain.

No `GameData` folder or gameplay modules were found/reported in the inspection. No `Prototype_Lobby` exists.

## Lighting and audio

The latest inspection confirmed:
- Lighting Brightness: 2.2.
- Exposure: 0.
- Atmosphere density: 0.22.
- Atmosphere haze: 1.0.
- Terrain water transparency: 0.75.
- Terrain water color: turquoise.
- SoundService is empty.

These are experimental values, not final approved settings. Earlier notes mentioned Sky, SunRays, Bloom, DepthOfField, ColorCorrection, and Atmosphere; confirm current children and exact properties before modifying lighting.

## Viewport status

On 2026-12-20, the user reported that the Studio viewport was working normally and there were no current problems. Claude's earlier captures had been black, and the latest report did not include a new screenshot-based retest. Treat the current issue as user-confirmed resolved, while retaining the distinction that Claude has not independently reproduced or re-tested it.

## Latest implementation status

- Latest Studio inspections were read-only.
- Claude reported no changes to Roblox Studio during those inspections.
- No scripts, objects, or assets were created or modified in those inspections.
- No save or publish was performed.
- The existing Shallows prototype and backups remain the recorded baseline.
- The full capture-and-return gameplay loop and production game systems are not yet verified as implemented.

## Confirmed gaps in the recorded snapshot

The following have not been reported as finished:
- A polished final lobby prototype.
- Replacement of the 32 temporary blockout kelp parts.
- A complete capture-and-return gameplay loop.
- Final creature models and behaviors.
- Complete zone content for all six regions.
- Production-ready inventory, skills, equipment, shops, quests, trading, and UI.
- Complete persistence and server-side validation.
- Full mobile and multiplayer testing.
- Final audio and release polish.

## Safety and change control

- Preserve `Lobby_Backup_v1` and `LightingBackup_v1`.
- Do not delete `ServerStorage.Templates` or either coral asset without checking dependencies and obtaining approval.
- Inspect the place and current backups before modifying or replacing anything.
- Never publish the experience, delete backups, or upload additional assets without explicit approval.
- Update this file after every meaningful verified implementation change. Record what was actually tested.
