# ABYSS - Project State

Purpose: record what is known to exist, separate from planned work.

Latest implementation report: 2026-12-20. Claude reports that starter-creature capture groundwork has been added and partially exercised in a Roblox Studio Play session. This is a user-provided report and has not been independently re-tested by ChatGPT. The end-to-end capture/reward interaction remains unverified.

Evidence note: distinguish objects/scripts confirmed in Edit mode from runtime objects created during Play mode. Any unsaved Studio changes may be lost if the session closes. Claude reported no save or publish was performed in its latest implementation pass.

## Roblox experience

- Experience/place name: ABYSS
- Place ID: 133167205383260
- Game ID: 10790568813
- Roblox Studio and Claude Desktop are installed.
- Roblox Studio MCP is connected and has performed read-only inspections and a Play-session test.
- The user confirmed the Team Create account faridanour is their own account.
- The viewport was confirmed by the user to be working normally on 2026-12-20. Claude had previously reported black captures and did not independently verify the viewport fix in the latest run.

## Verified live Workspace structure (2026-12-20)

Top-level Workspace items reported:
- Workspace.CoralAssets
- Workspace.Terrain
- Workspace.Lobby
- Workspace.Prototype_Shallows
- Workspace.Camera

Other verified properties:
- StreamingEnabled = true.
- Baseplate is absent, consistent with the earlier approved deletion.
- The Lobby contains 161 parts.
- Lobby contains Structure, Dome, Plaza, and Portals.
- The SpawnLocation is inside Lobby.Plaza.

The older lobby and lighting backups remain preserved in ServerStorage as described below. A polished replacement lobby prototype has not been built.

## Shallows prototype

A prototype named Prototype_Shallows was reported around 80 x 80 studs, centered near (600, 0, 0). Its reported children:
- RockFormations
- CoralFormations
- Effects
- BLOCKOUT_Kelp (32 temporary blockout kelp parts)

Previously reported environment details:
- Sand seabed with a winding channel.
- Rocky basin edge and rock formations.
- A submerged tunnel or arch-cove feature.
- Terrain water.
- Around 24 rock/coral meshes in formations.
- Transparent light-ray elements, floating particles, and bubble effects.

The 32 BLOCKOUT_Kelp parts are temporary blockout, not final art. They should be replaced with suitable optimized stylized meshes after the intended design and asset workflow are agreed.

## Coral assets

The latest inspection confirmed Workspace.CoralAssets contains:
- ABYSS_CoralRocks_Split (8 MeshParts).
- The older ABYSS_CoralRocks asset, which is still present.

Previously reported Blender/Roblox asset work:
- Four low-poly rock forms were made, with separate rock and coral geometry.
- Uploaded asset: 105876385943461, named ABYSS_CoralRocks_Split.
- The asset was reported as approved.
- An older asset ID 139970305808964 was explicitly left untouched.

Do not delete or replace either coral asset without inspecting dependencies and obtaining approval.

## ServerStorage and backups

The latest inspection confirmed:
- ServerStorage.LobbyBackups.Lobby_Backup_v1 (134 parts).
- ServerStorage.LightingBackup_v1 contains Effects, LightingProperties, TerrainWater, and TerrainMaterialColors.
- ServerStorage.Templates exists and was inspected as empty (0 children and 0 descendants).

Preserve all backups. Do not delete Templates unless its use and dependencies have been checked again and the owner explicitly approves deletion.

## Scripts, services, remotes, and UI

### Initial read-only inspection (before gameplay implementation)

The following instances existed:
- ServerScriptService.Main
- ServerScriptService.Services
- StarterPlayerScripts.Main (LocalScript)
- ReplicatedStorage.Shared.Config
- ReplicatedStorage.Remotes
- StarterGui.MainHUD

Their initial contents:
- StarterPlayerScripts.Main: only printed "ABYSS client started".
- ReplicatedStorage.Shared.Config: GameName = "ABYSS", Version = "0.1.0".
- ReplicatedStorage.Remotes: empty.
- StarterGui.MainHUD: enabled, empty ScreenGui, ResetOnSpawn = true.
- ServerScriptService.Services: empty.
- ServerScriptService.Main: enabled Script that required ReplicatedStorage.Shared.Config and printed the game name/version.

### Latest implementation reported by Claude (2026-12-20)

Shared / ReplicatedStorage:
- Shared.Config was updated to version 0.1.1.
- Added settings: CaptureRange = 14, CaptureCooldown = 2 seconds, RespawnTime = 45 seconds, CoinsPerCapture = 25.
- Added Shared.Creatures ModuleScript with one starter creature:
  - ID: sunny_guppy
  - Display name: Sunny Guppy
  - Rarity: Common
  - Catch chance: 60%
  - Zone: Shallows
- Added Remotes.CaptureResult and Remotes.InventoryUpdated RemoteEvents, described as server-to-client notifications.

Server / ServerScriptService:
- Updated Main to require the services, create in-memory inventories when players join, clear inventories when players leave, and call CaptureService.Init().
- Added Services.Inventory ModuleScript:
  - Holds coins and creature list in memory.
  - Rejects negative, NaN, and non-number coin amounts.
  - Rejects non-string species IDs.
  - No DataStore persistence yet.
- Added Services.CaptureService ModuleScript:
  - Creates three CaptureSpawn_sunny_guppy points on the seabed in workspace.CaptureSpawns at server runtime.
  - Each spawn has a ProximityPrompt.
  - On prompt trigger, the server reportedly checks distance, cooldown, caught state, and catch roll, then grants the creature and coins and schedules a respawn.
  - The successful interaction path has not yet been tested end to end.

Client / StarterPlayerScripts:
- Updated Main LocalScript to receive coin/inventory updates and show capture feedback as a fading toast.
- Exact source has not been independently reviewed here.

StarterGui:
- Added MainHUD.CoinLabel (top-left).
- Added MainHUD.ToastLabel (bottom-center).

### Runtime test findings reported by Claude

- Fifteen offline unit checks reportedly passed, covering config values, creature lookup, coin and creature inventory logic, and rejection of invalid inputs.
- In a Play session, three spawn points existed, each with an enabled ProximityPrompt and Caught = false.
- Spawn positions were reportedly corrected to sit 4 studs above the seabed. The earlier raycast hit Terrain water at the top of the voxel region; the implementation was changed to read Terrain voxels and skip Water.
- Both remotes existed in the Play session.
- The HUD existed in PlayerGui.
- The server printed its startup message.
- A real ProximityPrompt interaction could not be triggered from Claude's tools. Therefore actual capture success, creature grant, +25 coin reward, client toast, and 45-second respawn are not verified.
- A server test-harness read did not find an inventory for the joined player. The cause is unresolved and should be diagnosed before treating the inventory path as verified.
- Only one player was present; multiplayer behavior was not tested.

### Save/publish status

Claude reported that it did not save or publish the place during the implementation pass. The current Studio session may contain unsaved edits. Confirm that the new scripts and UI are still present, inspect them, and save the place after review. Do not publish without explicit approval.

## Lighting and audio

Previously confirmed experimental settings:
- Lighting Brightness: 2.2.
- Exposure: 0.
- Atmosphere density: 0.22.
- Atmosphere haze: 1.0.
- Terrain water transparency: 0.75.
- Terrain water color: turquoise.
- SoundService was previously empty.

These are experimental values, not final approved settings. Confirm current children and exact properties before modifying lighting.

## Current implementation status

- A single starter creature definition has been added.
- The first capture service and in-memory inventory code have been written.
- Basic coin and toast HUD labels have been added.
- Spawn creation and prompt presence were tested in Play mode according to Claude's report.
- The actual capture-to-reward-to-respawn flow is not yet verified.
- Inventory was not visible through the server test-harness read; investigate this.
- Inventory and coins are not persistent.
- No collection-book UI, return-to-lobby reward spend, or upgrade purchase is implemented.
- No creature visual model has been added.
- No multiplayer test has been completed.
- The full Priority 2 gameplay milestone is therefore in progress, not complete.

## Safety and change control

- Preserve Lobby_Backup_v1 and LightingBackup_v1.
- Do not delete ServerStorage.Templates or either coral asset without checking dependencies and obtaining approval.
- Do not upload a creature model or other assets without the owner's approval.
- Inspect scripts and test the actual interaction before claiming the gameplay loop works.
- Confirm the current Studio session still contains the edits and save after review; do not publish without explicit approval.
- Update this file after every meaningful verified implementation change. Record what was actually tested.
