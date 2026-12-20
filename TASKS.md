# ABYSS - Full Game Roadmap

**OVERRIDING OWNER DIRECTION:** The existing Lobby and Prototype_Shallows are rejected legacy prototypes and are NOT the final map. Build a completely new Hub/Lobby and all six stages from scratch under `Workspace.ABYSS_V2_World` (or a documented equivalent), following `WORLD_REBUILD_SPEC.md`. Do not reuse the old maps' layout, geometry, composition, or visual language. Preserve old maps and backups unchanged as rollback/reference material; do not waste time polishing them. The new Hub and six stages are the intended final game world.

ABYSS is intended to become a complete, polished multiplayer underwater exploration and creature-collection game. This roadmap is the execution order. The new world must be a true replacement in design and gameplay, while the old prototypes remain safely archived until explicit cleanup approval.

Status: [ ] not started; [~] in progress or not fully verified; [x] implemented and tested for the stated scope; [?] blocked.

## Phase 0: stabilize the working project

- [x] Confirm the correct Roblox place (133167205383260).
- [x] Confirm Roblox Studio MCP can inspect the live place.
- [x] Record existing lobby, Shallows prototype, coral assets, and backups.
- [x] Inspect the initial client/config/remote/HUD contents before the first gameplay implementation.
- [~] Verify that the current gameplay scripts and latest RequestInventory fix remain present and are saved.
- [ ] Verify a real capture interaction end to end.
- [ ] Verify inventory snapshot round-trip with an observable non-default value or server/client test signal.
- [ ] Confirm the current code baseline and record exact script sources.
- [ ] Establish a reliable local source/Git workflow after confirming Roblox export/sync method.
- [x] Add a place-scoped Rojo 7.8.1 manifest for the v2 source slice, restricted to PlaceId 133167205383260.
- [x] Make every mapped Rojo container preserve unknown Studio instances; add automated guard tests and keep v2 bootstraps disabled by default.
- [x] Default ProfileStore.Mock in every environment; require an exact non-production test PlaceId allowlist before real DataStore access.
- [x] Pin Rojo 7.8.1 and StyLua 2.7.0 with Rokit; add VS Code Rojo/Luau LSP workspace recommendations.
- [x] Add CI validation for Python contracts, StyLua, Rojo build/sourcemap, and Luau LSP analysis; latest run 50643388441 passed.
- [ ] Install Rokit on the owner's Windows PC, run `rokit install`, install the Rojo Studio plugin, and install the recommended VS Code extensions.
- [ ] Enable and verify Roblox Studio's built-in MCP Quick Connect with Claude Desktop without deleting the existing working MCP connection.
- [ ] First local Rojo sync: back up the place, verify the exact PlaceId, inspect Explorer, and confirm old map/scripts/backups remain untouched before enabling either disabled v2 bootstrap.

## Phase 1: art direction and visual rebuild (highest priority)

The owner has rejected the current map, Lobby, and basic UI. Do not extend or polish them into the final experience. The entire playable world must be rebuilt from scratch.

- [ ] Produce the ABYSS visual bible: palette, materials, lighting, shape language, scale, creature proportions, iconography, typography, and UI components.
- [ ] Study quality references for Roblox environments and UI. Analyze composition, readability, and navigation; do not copy assets or layouts.
- [x] Restore Blender MCP connection: Blender 5.3 responds on localhost:9876 after the owner opened Blender, enabled the add-on, and started the server.
- [x] Inspect the currently open Blender scene read-only: Camera and Light are present; default Cube is active; prior CoralRock meshes are absent; scene contains 3 objects and 1 mesh datablock. No changes were made.
- [x] Check ABYSS_Assets for prior exports. Both FBX files exist; no previous .blend was found. Imported ABYSS_CoralRocks_Split.fbx into Recovered_CoralAssets as 8 objects (360 triangles total), leaving original FBX files untouched.
- [x] Create first local ArtKit_v1 pass: ten individual FBX files, ArtKit_v1.blend, and three contact sheets. Total reported 2,342 triangles. First pass is a blockout-quality foundation and has not been approved as final art.
- [~] Create ArtKit_v2 as a separate version. Claude reports nine refined meshes plus the original v1 tube coral carried over unchanged, ten FBX exports, and ArtKit_v2.blend saved. Close-up individual renders and the full contact sheet were still pending when Claude's usage limit ran out. Verify files, finish renders, then present for owner review.
- [ ] Create `Workspace.ABYSS_V2_World` with a clean Hub + Zones hierarchy. The old Lobby and Prototype_Shallows stay untouched as deprecated legacy content.
- [ ] Build the NEW final Hub/Lobby from scratch: central spawn plaza, large signature landmark, six distinct gates, shops/services, quest/tutorial space, Creature Gallery, social space, and hoverboard station/test loop.
- [ ] Build ALL six complete stages, not just one starter area: The Shallows, Coral Gardens, Kelp Forest, Sunken Ruins, The Deep, and Abyssal Trench. Follow every stage-specific brief in `WORLD_REBUILD_SPEC.md`.
- [ ] Give every stage an arrival area, main route, optional discovery route, focal landmark, creature habitats, quest/objective point, safe return/exit, and hoverboard-friendly paths.
- [ ] Build each stage with a distinct macro silhouette, path topology, elevation rhythm, landmarks, prop families, flora, and lighting treatment. No six palette-swapped copies.
- [ ] Replace primitive/basic visual language with deliberate custom Blender meshes and cohesive materials. Invisible supports/collision may use Parts; visible hero art may not be primitive placeholders.
- [ ] Integrate the new Hub as the v2 default spawn destination after its basic Play-mode navigation/spawn test. It is the intended final Lobby, not an optional prototype of the old one.
- [ ] Make every portal lead to the corresponding new stage and provide a working return path to the new Hub.
- [ ] Do not block world-building while waiting for an owner review of asset previews. Continue safe local/Studio work, and present actual screenshots at meaningful milestones. Owner approval is required before deleting old maps/backups or publishing, not before creating the new world.
- [ ] Build a complete simulator-style UI prototype: main HUD plus a colorful left-side navigation rail for Shop, Gamepasses, Hoverboards, Inventory, Collection, Skills, Zones, Quests, and Settings; include polished panels, icons, toasts, and responsive states.
- [ ] Build an original premium ABYSS join/loading screen using ReplicatedFirst: colorful cartoon scene, ABYSS logo, subtle animation, genuine essential-asset progress, short gameplay tips, and smooth transition into the hub; follow `LOADING_SCREEN_SPEC.md` and test cold/warm joins plus mobile layouts.
- [ ] Ensure the UI design is consistent, polished, readable, and works at mobile aspect ratios.
- [ ] Provide in-game screenshots at normal camera distance and an asset/triangle/performance summary.
- [ ] Provide actual Roblox Studio screenshots for the new Hub and all six stages at normal player scale; include spawn view, portals, stage routes, hero landmarks, and representative exploration spaces.
- [ ] Run Play-mode checks for spawning in the new Hub, entering all six stages, walking, hoverboard traversal, boundaries, and returning to Hub.
- [ ] Keep the old Lobby/Prototype_Shallows and backups recoverable. Do not delete them without explicit owner approval.

## Phase 2: complete the first polished playable vertical slice

- [~] Define the first creature, Sunny Guppy, and basic capture data.
- [~] Implement starter capture/in-memory inventory groundwork.
- [~] Implement RequestInventory snapshot request and client listener ordering; actual round-trip still needs visible verification.
- [ ] Verify actual capture, creature grant, coin reward, HUD update, toast, prompt disable, and respawn.
- [ ] Add a stylized Sunny Guppy model and simple distinctive movement/idle behavior after local asset preview and approval for Roblox upload.
- [ ] Build the collection book and inventory views.
- [ ] Build the first equipment/skill upgrade interaction and coin sink.
- [ ] Add return-to-hub/teleport flow and clear zone exploration/reward feedback.
- [ ] Add beginner tutorial prompts teaching walking, hoverboard use, zone portals, creature capture, collection, and upgrades.
- [ ] Test the complete loop in a real Play session with at least two players.
- [ ] Polish the vertical slice so the hub, Shallows, UI, creature, and gameplay all feel like one finished game.

Acceptance: a new player can spawn at the hub, understand the UI, enter the Shallows, explore, find and capture a creature, receive correct server-granted rewards, see the discovery in the collection, return to the hub, purchase a meaningful upgrade, and repeat.

## Phase 3: production systems and persistence

- [ ] Organize robust server services for player data, inventory, currency, capture, zones, skills, equipment, quests, shops, and trading as the systems are needed.
- [ ] Implement DataStore loading/saving, autosave, retries, safe shutdown handling, and session-conflict protection.
- [ ] Validate all client-to-server remotes and rate-limit requests.
- [ ] Add idempotency/duplicate protection for reward and purchase flows.
- [ ] Implement server-authoritative equipment upgrades, skill unlocks, and zone access.
- [ ] Add inventory capacity, duplicate rules, and collection metadata.
- [ ] Test reconnects, multiple players, failed saves, spam requests, and edge cases.

## Phase 4: all six zones and creature content

- [ ] Complete The Shallows.
- [ ] Build Coral Gardens with unique landmarks/routes and at least four creatures.
- [ ] Build Kelp Forest with unique landmarks/routes, hidden paths, sonar gameplay, and at least four creatures.
- [ ] Build Sunken Ruins with puzzles/treasure and at least four creatures.
- [ ] Build The Deep with distinctive ground-based routes, traversal challenges, and capture encounters, plus at least four creatures.
- [ ] Build Abyssal Trench as a distinct endgame region with at least four creatures.
- [ ] Create at least 24 unique, optimized creature models with animations and habitat behavior.
- [ ] Add rarity, discovery, size/variant, and mutation systems only after core balance is stable.
- [ ] Give every zone distinct audio, environment storytelling, and a memorable focal landmark.

## Phase 5: complete progression, UI, and social features

- [ ] Finish all UI panels and mobile interaction states, including the left-side Gamepasses and Hoverboards panels.
- [ ] Implement the left-side Gamepasses panel with pass cards, clear benefits, and official Roblox purchase prompts; verify ownership on the server. Do not invent pass IDs or prices.
- [ ] Add optional Gamepass benefits such as cosmetics, VIP title, extra storage, or hoverboard variants only after free progression is balanced.
- [ ] Add all planned skills: Harpoon, Capture Net, Abyss Trap, Sonar, Shockwave, and the late-game Abyssal Core concept.
- [ ] Add progression for walk speed, hoverboard tiers/handling/boost, capture tools, inventory capacity, and storage. Do not add depth-rating or oxygen upgrades.
- [ ] Add daily quests, zone objectives, collection milestones, and rewards.
- [ ] Add trading with atomic server ownership checks and confirmation from both players.
- [ ] Add social hub, parties/co-op where useful, and creature display/gallery features.
- [ ] Add tutorial, settings, accessibility, and reconnect/error messaging.
- [ ] Build the Shop UI in placeholder mode using `MONETIZATION_SPEC.md`: clear cards with actual benefits/prices, item previews, ownership states, and purchase confirmation flow.
- [ ] Add contextual offer cards that appear only at relevant moments (for example, while viewing a hoverboard or upgrade), with a clear dismiss control, sensible frequency caps, and no interruption to active gameplay.
- [ ] Prototype a 2× Coins Boost offer (15 minutes active play, proposed 9 Robux) with exact effect disclosure; also make equivalent boosts earnable through selected quests/milestones.
- [ ] Keep all product IDs unset and actual paid prompts disabled until the owner approves Creator Dashboard product setup; implement server-side receipt processing and idempotent reward grants before any real Developer Product is sold.

## Phase 6: audio, optimization, balance, and release readiness

- [ ] Add verified, properly licensed/original ambience, zone music, creature sounds, and interaction audio.
- [ ] Polish bubbles, particles, rays, water readability, and zone transitions.
- [ ] Optimize meshes, textures, scripts, streaming, mobile memory, and load times.
- [ ] Balance catch chances, reward values, cooldowns, gear costs, and progression through testing.
- [ ] Test desktop, mobile, touch, controller where practical, and multiplayer.
- [ ] Fix Output errors and serious bugs.
- [ ] Review optional cosmetics/convenience/early unlock monetization only after the free game is satisfying.
- [ ] Obtain explicit owner approval before uploads, paid product configuration, Robux spending, or publishing.
- [ ] Final owner review, then publish only after explicit approval.

## Latest Studio inspection and next action (2026-12-20)

Claude completed a read-only inspection and reported no changes:
- Place 133167205383260, Edit mode, connected.
- Lobby present, 161 parts; remains the rejected older baseline.
- Prototype_Shallows present, 91 parts, including 32 BLOCKOUT_Kelp cylinders.
- CoralAssets present, reported as 12 parts total, including the split and original sets. Exact child-level reconciliation with the earlier count of eight MeshParts plus the older set remains to be confirmed if needed.
- CaptureSpawns is absent in Edit mode, as expected because CaptureService creates it at runtime during Play.
- Main, Services, Shared.Config, Shared.Creatures, and three RemoteEvents are present.
- LobbyBackups and LightingBackup_v1 are intact.
- MainHUD still contains only the two starter labels; it is not the final UI.
- No changes were made during this inspection.

Next active task: after Claude's usage limit resets, resume from ArtKit_v2.blend. First verify the saved project and ten FBX exports, then finish the pending close-up front/side/three-quarter renders and a clear full-kit contact sheet. Show the actual renders and a Blender screenshot for owner review. Do not rebuild ArtKit_v1/v2, start the Shallows layout before visual review, upload Roblox assets, or replace the old map.

## Blender kit first-pass report (2026-12-20)

Claude reports the previous split FBX was found and imported into a new Blender collection named Recovered_CoralAssets (8 objects, 360 triangles total). No saved prior .blend file was found. The original source FBX files were left untouched.

Claude then created ArtKit_v1 locally:
- ArtKit_v1.blend saved as a copy.
- Ten individual FBX exports named ART_*.fbx.
- Three contact sheets in the renders folder (front, three-quarter, top).
- Output folder: C:\\Users\\selim\\ABYSS_Assets\\ArtKit_v1\\
- Existing Cube, Camera, Light, recovered coral objects, and original FBX files were reportedly left untouched.
- No Roblox upload was performed.
- No Shallows layout has been started.

First-pass triangle counts:
| Mesh | Triangles | Material |
|---|---:|---|
| ART_Coral_Branching_01 | 288 | Coral_Orange #FF9650 |
| ART_Coral_Plate_01 | 320 | Coral_Yellow #FFD75A |
| ART_Coral_Brain_01 | 320 | Coral_Purple #A06EE6 |
| ART_Coral_Tube_01 | 192 | Coral_Pink #FF78A0 |
| ART_Rock_Arch_Heavy_01 | 260 | Rock_Teal #2D5F69 |
| ART_Rock_Arch_Slender_01 | 260 | Rock_Sand #C9B48A |
| ART_Cave_Entrance_01 | 342 | Cave_Shadow #1E3A46 |
| ART_Kelp_Curve_01 | 120 | Kelp_Green #3FA66A |
| ART_Kelp_Curve_02 | 120 | Kelp_Green #3FA66A |
| ART_Kelp_Curve_03 | 120 | Kelp_Light #7ED67A |

Total reported: 2,342 triangles. Coral_Cyan #5AE1E6 is defined but unused. Plate, brain, and cave exceed the approximate 300-triangle target slightly.

Quality assessment from Claude: the silhouettes and details still look procedural/basic; arches are smooth loops, kelp are bent tapered ribbons, branch/tube corals are cylinder unions, brain coral lacks readable ridged folds, and cave is an arch plus flat disc without convincing interior depth. Current contact sheets were too distant to inspect fine detail. Treat this as a first blockout kit, not final approved art.

Next action: do one focused refinement pass, especially brain coral surface folds, more organic coral branching/plate variation, more sculpted asymmetrical arches, a cave with visible interior depth/thickness, and kelp with multiple shaped blades. Re-render close-up views with useful framing and show per-mesh triangle counts. Keep all work local. No upload or replacement is approved.

## Current session handoff (2026-12-20)

Claude's five-hour usage limit ran out after it created the ArtKit_v2 Blender project and ten FBX exports. The latest report says close-up renders and the contact sheet were the next actions, but does not confirm they were completed. Resume from CURRENT_HANDOFF.md after Claude's interface allows usage again. Do not rebuild existing assets or start a large Shallows layout before renders are reviewed.

## Current blockers and rules

- The current map and UI have been explicitly rejected by the owner as poor quality. Visual rebuild is the immediate priority.
- The current capture/reward path is not yet verified end to end.
- The existing map, lobby, old coral assets, and backups must remain intact while v2 prototypes are built.
- Only one agent may write to Roblox Studio at a time.
- Claude is the primary Studio/Blender implementer; ChatGPT maintains the shared docs and reviews.
- The repository does not automatically sync with the live place or Claude's private MCP integration.

## Handoff rule

At the end of each implementation step, report exact changed instances/files/assets, screenshots when visual work is involved, tests performed and not performed, save/publish state, blockers, and the next roadmap task. Update PROJECT_STATE.md and TASKS.md. Never claim completion merely because code was drafted.


## Latest ArtKit_v2 checkpoint (2026-12-20)

Claude reports:
- Created a separate Blender collection named ArtKit_v2.
- Built nine refined meshes; tube coral was not included in the refinement work and was carried over unchanged from v1 to complete the ten-mesh set.
- Saved ten FBX exports and an ArtKit_v2.blend project.
- Next action was rendering each mesh individually from front, side, and three-quarter views, plus a full-kit contact sheet.
- Claude's usage limit ran out at this point. Render completion is not confirmed.
- No Roblox upload was reported.

After usage resets, verify ArtKit_v2.blend and all ten FBX files exist, resume rendering only (do not rebuild), then show the results for owner review.


## Owner clarification: movement, hoverboards, and simulator UI (2026-12-20)

The owner clarified that players must **walk on the ground, not swim underwater**. Keep the underwater cartoon world theme, but make all player routes walkable. Hoverboards are a major traversal/progression feature. Do not build swimming locomotion, oxygen meters, or dive timers.

The UI must include a polished, original simulator-style vertical navigation rail on the left, with Shop, Gamepasses, Hoverboards, Inventory, Collection, Skills, Zones/Worlds, Quests, and Settings. Gamepasses should have a dedicated panel with clear benefits and Roblox purchase prompts. Do not invent IDs/prices; verify ownership server-side and preserve meaningful free progression.

Required visual acceptance for this direction: show an avatar walking, mounting/riding a hoverboard, entering a zone portal, and opening the left-side navigation and Gamepasses panel. Review desktop and mobile layouts.


## Detailed implementation specifications

- [ ] Implement Hoverboards according to HOVERBOARD_SPEC.md.
- [ ] Implement the left-side simulator UI and all panels according to SIMULATOR_UI_SPEC.md.
- [ ] Implement the Gamepasses panel with transparent benefits and official Roblox purchase prompts after real IDs are approved.
- [ ] Demonstrate ground walking, hoverboard riding, portal travel, and the left-side menu in a Play test.


## New specs and current collaboration setup (2026-12-20)

- [x] Add HOVERBOARD_SPEC.md covering walking-compatible board movement, mount/ride/boost/dismount, progression, server validation, UI, and tests. This is a specification only; the system is not implemented.
- [x] Add SIMULATOR_UI_SPEC.md covering the left-side navigation rail, Gamepasses, Hoverboards, Shop, Inventory, Collection, Skills, Zones, Quests, Settings, responsive behavior, and visual acceptance. This is a specification only; the UI is not implemented.
- [x] Create GitHub issue #1 to resume ArtKit_v2 verification and finish its renders: https://github.com/unknown534g/ABYSS/issues/1
- [x] Verify GitHub integration has admin/maintain/push access to the private ABYSS repository.
- [x] Confirm Context7 and Superpowers connections (2026-12-20). Context7 is available for current Roblox Creator documentation; use Superpowers for structured implementation and verification where its workflow is exposed.
- [ ] Connect Figma if the owner wants a dedicated visual-design workspace.


## Additional v2 source work (2026-12-20)

- [x] Fail closed on live DataStore access in all environments unless a specific unpublished non-production test PlaceId is explicitly allowlisted.
- [x] Add a server-owned creature spawn manager with weighted zone pools and fresh-instance respawn.
- [x] Wire the manager into the isolated v2 Rojo mapping and server bootstrap.
- [ ] Create final optimized creature Models under ServerStorage.ABYSS_V2.Creatures and tag spawn markers in the new Hub/zones.
- [ ] Run Roblox Studio Play tests for population caps, captures, fresh respawns, tag removal, multiplayer, and performance.
