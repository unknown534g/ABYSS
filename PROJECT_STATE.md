# ABYSS - Project State

Purpose: record what is known to exist, separate from planned work.

## Owner direction and current quality assessment (2026-12-20)

The owner has explicitly said the current map, overall design, and UI quality are poor and wants ABYSS developed into the full game described in GAME_DESIGN.md. Treat the current Lobby, Prototype_Shallows, basic HUD, and starter gameplay as prototypes, not acceptable final quality. The immediate production priority is a visual rebuild: establish a consistent stylized cartoon low-poly art direction, create new side-by-side hub and Shallows prototypes using custom Blender assets where appropriate, and build a polished responsive UI. Preserve the existing map, scripts, assets, and backups while creating v2 prototypes. Do not replace/delete old content until the owner reviews and approves the new versions.

The owner wants Claude to act as the primary Roblox Studio/Blender implementer, with ChatGPT maintaining GitHub documentation and reviewing plans/results. Routine implementation should proceed through the roadmap without asking permission at every small step. Explicit approval is still required before publishing, spending Robux, configuring paid products, uploading Roblox assets, deleting backups, changing repository access, or making irreversible data/economy changes.

Latest implementation report: 2026-12-20. Claude reports that starter-creature capture groundwork and the RequestInventory snapshot request have been added and partially exercised in a Roblox Studio Play session. This is a user-provided report and has not been independently re-tested by ChatGPT. The end-to-end capture/reward interaction and an observable inventory snapshot round-trip remain unverified.

Evidence note: distinguish objects/scripts confirmed in Edit mode from runtime objects created during Play mode. Any unsaved Studio changes may be lost if the session closes. Claude reported no save or publish was performed in its latest implementation pass.

## Latest read-only Studio inspection (2026-12-20)

Claude reported a fresh inspection in Edit mode, place ID 133167205383260, and made no changes:
- Lobby exists and contains 161 parts; it remains the older visual baseline rejected by the owner.
- Prototype_Shallows exists and contains 91 parts, including 32 BLOCKOUT_Kelp cylinders.
- CoralAssets is present and was reported as 12 parts total, including the split and original sets. The precise child-level breakdown was not included in this latest report; earlier inspection recorded the split asset as eight MeshParts and an older coral set.
- CaptureSpawns is absent in Edit mode, expected because the server creates it at runtime in Play mode.
- Main, Services, Shared.Config, Shared.Creatures, and three RemoteEvents are present.
- LobbyBackups and LightingBackup_v1 remain intact.
- MainHUD still contains only the two starter labels and is not the polished UI.
- No changes were made during this inspection.

The next planned work is a local Blender asset kit for the Shallows: four coral base forms with color/material variants, two rock arches, one cave mouth, and three curved/tapered kelp forms. Claude proposed a target of approximately 300 triangles or fewer per mesh. Previews and mesh statistics must be shown before any Roblox asset upload. No upload or replacement is authorized yet.

## Blender asset-work status (2026-12-20)

Blender MCP connection is now working: the owner opened Blender 5.3, enabled the MCP add-on, and started its server; Claude confirmed a response from `localhost:9876`.

Claude performed a read-only inspection of the current Blender scene. Camera and Light are present; the active object is the default Cube. The prior CoralRock objects and split pieces are absent. Datablock counts indicate a fresh startup-like scene with 3 objects and 1 mesh (the Cube). No scene changes were made.

Previously reported local exports include `C:\\Users\\selim\\ABYSS_Assets\\ABYSS_CoralRocks_Split.fbx`. The existence of that file, any original FBX, or a saved `.blend` must be checked on the actual machine before assuming it remains available. Check the `ABYSS_Assets` folder first. If the split FBX exists, import it into a new collection without overwriting or deleting anything. If no prior source/export exists, continue creating ArtKit_v1 independently. Do not delete the default Cube, Camera, or Light.

First local kit pass is now reported as created and exported. Existing scene objects and recovered assets were reportedly preserved. No Roblox upload was performed.

Output folder: `C:\\Users\\selim\\ABYSS_Assets\\ArtKit_v1\\` with `ArtKit_v1.blend`, ten `ART_*.fbx` exports, and three contact sheets under `renders\\`.

Reported meshes and triangle counts: branching coral 288; plate coral 320; brain coral 320; tube coral 192; heavy rock arch 260; slender rock arch 260; cave entrance 342; three kelp forms 120 each. Total reported: 2,342 triangles. Materials/colors: orange `#FF9650`, yellow `#FFD75A`, purple `#A06EE6`, pink `#FF78A0`, teal rock `#2D5F69`, sand rock `#C9B48A`, cave shadow `#1E3A46`, green kelp `#3FA66A`, light green kelp `#7ED67A`; unused cyan `#5AE1E6`. Plate, brain, cave are slightly above the approximate 300-triangle target.

Claude's own visual assessment: the kit reads with distinct colors and silhouettes but some shapes remain too procedural/basic. Arches are smooth loops, kelp are bent ribbons, brain coral lacks ridged folds, and the cave lacks convincing interior depth. The contact sheets were reportedly framed too far away to judge details. This kit is a first pass, not approved final art. Perform one bounded refinement pass and produce well-framed close-up multi-angle renders before layout or asset upload.

Planned local deliverables, now partially superseded by the first-pass kit:
- Four coral forms: branching, plate, brain, and tube, with palette material/color variants.
- Two rock arches.
- One cave entrance.
- Three curved/tapered kelp forms.
- Target approximately 300 triangles or fewer per mesh where practical.
- Multi-angle renders, Blender source project, FBX exports, per-mesh triangle counts, and palette hex values.

## ArtKit_v2 refinement checkpoint (2026-12-20)

Claude reports that it created a separate collection named `ArtKit_v2` and refined nine meshes. The tube coral was not part of the refinement list, so the v1 tube was carried over unchanged to complete the ten-mesh set. Claude reports that ten FBX exports and `ArtKit_v2.blend` were saved. The next action was to render each mesh close-up from front, side, and three-quarter views and create a full-kit contact sheet. Claude's usage limit ran out during this stage; the renders are not confirmed complete.

No Roblox upload was reported. No Shallows layout has been started. The v2 project and exports are local and must be verified by checking the actual files when Claude resumes. Do not rebuild or overwrite v1/v2 files. Resume by rendering and verifying the existing v2 assets, then present previews for owner review.

All work is to remain local until the owner reviews previews and explicitly approves Roblox asset upload. No upload is currently authorized or completed. Only after visual review should a side-by-side Shallows layout be built using the accepted meshes.

## Claude usage-limit handoff (2026-12-20)

The owner reports Claude's five-hour usage limit has now run out. An earlier Claude notice stated the limit would reset at 5:20 AM; check Claude's current interface for the actual availability rather than assuming it has reset. This is a temporary usage limit, not a Blender or project failure. The latest saved work is ArtKit_v2.blend plus ten FBX exports. Rendering was pending at the cutoff. Resume from CURRENT_HANDOFF.md and do not rebuild.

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
- Added Remotes.RequestInventory RemoteEvent for client-to-server snapshot requests. Server handler is read-only and reportedly rate-limits accepted requests to one per player every 0.5 seconds.

Server / ServerScriptService:
- Updated Main to require the services, create in-memory inventories when players join, clear inventories when players leave, and call CaptureService.Init().
- Latest update adds a RequestInventory.OnServerEvent handler. It returns an existing player's inventory snapshot and does not grant coins, creatures, or rewards. A per-player 0.5-second accepted-request interval is applied; the throttle's dropped-request behavior has not been independently observed.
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
- Latest update connects the InventoryUpdated listener before firing RequestInventory at client startup, addressing the race where the first server snapshot could arrive before the listener was connected.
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
- A prior server test-harness read did not find an inventory for the joined player. Claude suspects this was caused by the harness requiring a separate module instance/Lua state; that explanation is plausible but not proven.
- Only one player was present; multiplayer behavior was not tested.

### Inventory snapshot request update (2026-12-20)

Claude reported the following additional changes:
- Added `ReplicatedStorage.Remotes.RequestInventory` (client-to-server).
- Updated `ServerScriptService.Main` to listen for requests, apply a per-player 0.5-second accepted-request interval, and return the existing snapshot only when that player's inventory exists. The handler is read-only and does not grant rewards.
- Updated `StarterPlayerScripts.Main` to connect the `InventoryUpdated` listener before firing `RequestInventory` at startup, removing the earlier listener-order race.
- Play startup reportedly produced no console errors, both server and client startup messages appeared, the HUD showed its default `Coins: 0`, and a burst of five requests caused no errors.
- The snapshot round-trip is not yet visibly confirmed because the default label already says `Coins: 0`. The throttle's rejection behavior is also not confirmed by an observable signal.
- CaptureService, Inventory, map, lighting, and existing assets were reportedly untouched in this pass. No StudioTestHelper was added and nothing was published.

### Save/publish status

Claude's latest report does not explicitly confirm whether the changes were saved. Check the current Studio session and save after review. Do not publish without explicit approval.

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

## Latest owner interaction and visual feedback (2026-12-20)

- The owner successfully changed the character HumanoidRootPart Position through the Studio Properties panel to move toward the Sunny Guppy spawn area during Play mode.
- The owner has not yet reported a confirmed successful Sunny Guppy capture, a +25 coin reward, a success toast, or a respawn cycle. Do not mark the capture loop complete based only on the character-position edit.
- The owner explicitly described the current map, design, and UI as poor quality and requested the complete ABYSS game, including the previously discussed systems and polished cartoon art direction.
- The current lobby and Shallows must be treated as prototypes. Build side-by-side replacements first and preserve the original hierarchy and backups until the owner accepts the new versions.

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


## Owner clarification: walkable cartoon world and simulator UI (2026-12-20)

The owner clarified the intended core game mechanics:
- Keep the underwater cartoon theme, but players must walk/run on solid walkable ground. Do not use underwater swimming locomotion.
- Do not add player oxygen meters, realistic underwater physics, or dive timers as core mechanics.
- Hoverboards are a major traversal/progression feature.
- UI should follow a polished simulator-style layout with a vertical menu on the left and dedicated Shop, Gamepasses, Hoverboards, Inventory, Collection, Skills, Zones/Worlds, Quests, and Settings panels.
- Gamepasses are part of the planned left-side UI. Exact IDs/prices are not specified; ownership must be verified server-side and benefits clearly described.
- This is a new design clarification, not an implemented feature. Current map, UI, movement code, and systems have not yet been changed to implement it.
- Earlier documents/messages referring to swimming, dives, oxygen, or dive timers are superseded by GAME_DESIGN.md and STYLE_GUIDE.md as updated on 2026-12-20.


## ChatGPT collaboration and access check (2026-12-20)

- The GitHub integration was verified against private repository unknown534g/ABYSS. Repository visibility is private, default branch is main, and the connected GitHub integration reports admin, maintain, pull, push, and triage permissions.
- This ChatGPT session has no direct Roblox Studio MCP or Blender MCP tools. Claude remains the local operator for Blender and Roblox Studio. No direct Claude or Gemini orchestration/provider connector was found in the available integrations.
- Context7 and Superpowers connections were confirmed by the owner on 2026-12-20. Context7 is available for current Roblox Creator Hub documentation. Figma remains optional and is not connected.
- Context7 research checked Roblox's client-server security guidance and MarketplaceService Gamepass APIs. Remote inputs must be validated/rate-limited server-side; Gamepass benefits must rely on server-side ownership checks, not client-reported purchase state. References: [Client-server boundary security](https://create.roblox.com/docs/scripting/security/client-server-boundary), [Passes](https://create.roblox.com/docs/production/monetization/passes), and [MarketplaceService](https://create.roblox.com/docs/reference/engine/classes/MarketplaceService).
- Added HOVERBOARD_SPEC.md and SIMULATOR_UI_SPEC.md. These are detailed design/implementation specifications, not implemented game systems.
- Created GitHub issue #1 for the immediate ArtKit_v2 resume task: https://github.com/unknown534g/ABYSS/issues/1


## Owner directive: rebuild the entire playable world from scratch (2026-12-20)

The owner explicitly rejected the current `Workspace.Lobby` and `Workspace.Prototype_Shallows` as the environment ABYSS will use. They are deprecated legacy prototypes. They must not be polished into the final map, extended as the final world, or used as the design/layout base. Preserve them unchanged as rollback/reference material only.

The new intended game world must be built under `Workspace.ABYSS_V2_World` (or a documented equivalent) with:
- A completely new central Hub/Lobby that becomes the v2 default spawn destination after its basic Play-mode checks.
- Six distinct complete stages: The Shallows, Coral Gardens, Kelp Forest, Sunken Ruins, The Deep, and Abyssal Trench.
- Each stage with its own macro silhouette, path network, elevation, unique landmark, optional discovery route, creature habitats, quest/objective point, safe exit/return route, and hoverboard-friendly paths.
- A consistent bright, colorful, polished cartoon low-poly identity with custom Blender hero assets and no primitive blockout as finished visible art.
- Six readable world gates in the new Hub and correct gate/return behavior.
- The custom loading screen must lead into the new Hub, never the rejected legacy Lobby.

The detailed specification and acceptance checklist are in `WORLD_REBUILD_SPEC.md`. This directive overrides older notes that describe the new Hub/Shallows only as optional side-by-side prototypes or imply that world building must wait for a separate visual approval. Build the new world autonomously and present actual in-game screenshots and Play-test evidence at meaningful milestones. The owner must explicitly approve destructive deletion of old maps/backups and publication, but ordinary creation of the new Hub/stages does not require repeated approval.

## Latest loading-screen checkpoint (2026-12-20)

Claude reportedly created the custom ABYSS loading screen. The owner noted that the screenshot was taken mid-fade, revealing the legacy Lobby behind it. The early opaque loading frame and the correct final transition into the NEW Hub still need testing. Do not spend the next session redoing the loading screen from scratch; verify its saved implementation, correct any real transition issue, and make its destination the new Hub.


## Additional source work prepared while Claude usage is unavailable (2026-12-20)

Current source branch: `feature/v2-vertical-slice`  
Current PR: https://github.com/unknown534g/ABYSS/pull/2  
Latest known source commit at this handoff: `702153d10215a39a22ef167e9d361ee87bec6a0c`

### Changes in source control only

- ProfileStore.Mock is now the default in every environment. Live DataStore access is denied unless a dedicated non-production test PlaceId is explicitly allowlisted; mismatched and production PlaceIds fail closed.
- Added `CreatureSpawnService.lua`: one active creature per tagged spawn point, zone-weighted selection using catalog SpawnWeight, validated templates under `ServerStorage/ABYSS_V2/Creatures`, and fresh-instance respawn after successful capture.
- Successful capture now consumes/destroys the current creature model. The spawn manager creates a fresh instance instead of re-enabling the same model.
- Capture feedback is sent through a protected helper so a disconnect-time FireClient error does not strand the creature as permanently busy.
- Added spawn service to the isolated v2 Rojo mapping, server startup order, test plan, README, and source-contract tests.
- Added documentation for Roblox Studio's optional Playtest Agent Beta. If available under File → Beta Features, use it as a bounded gameplay tester, not as a second code/map writer. Claude remains the only live Studio writer.
- Added `RUSHERAI_BACKEND_REVIEW_PACKET.md` for independent manual review. RusherAI returned a high-load message; no RusherAI review has been received or claimed. The repository is private, so upload the packet file directly to a reviewer; never make the repo public just for a review.

### Verification gates

- Latest known source CI run: https://github.com/unknown534g/ABYSS/actions/runs/50645967677 (queued at handoff time; confirm final result before integrating).
- Gemini workflow: https://github.com/unknown534g/ABYSS/actions/runs/50645967920 (check whether the review step ran or was skipped; a green workflow with a skipped review is not an independent review).
- No new code has been integrated into Roblox Studio. No Blender files were edited. No map, assets, old scripts, backups, production data, monetization products, or published game were changed.
- Runtime acceptance still requires actual creature Model templates, tagged spawn points in the new world, Play-mode capture/respawn, multiplayer, mobile, and isolated test-place persistence checks.
