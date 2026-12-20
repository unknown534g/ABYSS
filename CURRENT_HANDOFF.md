# ABYSS - Current Handoff

**Last updated:** 2026-12-20  
**Repository:** https://github.com/unknown534g/ABYSS  
**Roblox place:** 133167205383260  
**Primary implementer:** Claude (Roblox Studio + Blender MCP)  
**ChatGPT role:** maintain shared GitHub state, plans, review, and technical handoffs.

## Immediate checkpoint

Claude's usage limit ran out during the latest session. Check Claude's own interface for current availability; do not assume a reset time.

**Latest reported local work:** Claude created a custom ABYSS join/loading screen. The owner reported that the screenshot was captured mid-fade, so the legacy Lobby was visible through the loading screen. The early loading frame and final transition are not yet visually verified. Claude had not built or shown the replacement Hub, new Shallows, or the other stages before the usage interruption.

**Important:** The old Lobby and old Prototype_Shallows are explicitly rejected and are NOT the final game map. Their remaining unchanged is expected only because the new world has not yet been built. Do not polish, reuse, or extend them. Keep them intact as rollback/reference only.

ArtKit_v2 was previously reported as saved with ten FBX exports; exact files and renders still require direct verification. Do not rebuild valid v2 assets.

## Required documents on resume

Read `STYLE_GUIDE.md`, `GAME_DESIGN.md`, `AGENTS.md`, `TASKS.md`, and `PROJECT_STATE.md` before continuing. `STYLE_GUIDE.md` is the acceptance standard for all visual work.

## Owner's full-game goal

Build the complete ABYSS Roblox game at polished quality:
- Stylized cartoon low-poly art direction, not realistic.
- Beautiful hub and six distinct underwater zones.
- At least 24 distinctive creatures as an initial target.
- Active capture tools and skills: Harpoon, Capture Net, Abyss Trap, Sonar, Shockwave, and late-game Abyssal Core concept.
- Inventory, collection book, coins, rewards, equipment, upgrades, zone unlocks, quests, daily rewards, trading, multiplayer, onboarding, persistence, audio, mobile support, and polished UI.
- Server-authoritative game state, validation, and saving.

The owner rejected the current lobby, Shallows map, and basic HUD as poor quality. They are prototypes, not final approved art. Preserve existing map, backups, scripts, and assets. Build side-by-side v2 prototypes and obtain owner review before replacing old content.

## Tool and environment state

- Blender 5.3 is open; MCP add-on is enabled; Blender MCP server responded on `localhost:9876`.
- Roblox Studio MCP was previously connected to place `133167205383260`.
- Only one AI should write to Roblox Studio at a time.
- The private GitHub repository is the shared record; it does not automatically sync Claude's local MCP session or the Roblox cloud place.

## Recovered original coral assets

- No old saved .blend file was found.
- Both original FBX files were found in `C:\Users\selim\ABYSS_Assets\`.
- `ABYSS_CoralRocks_Split.fbx` was imported into a Blender collection `Recovered_CoralAssets`, with 8 objects and 360 triangles reported.
- Original FBX files were left untouched.
- Default Cube, Camera, and Light were not to be deleted.

## ArtKit_v1 (preserve)

Folder: `C:\Users\selim\ABYSS_Assets\ArtKit_v1\`

Reported contents:
- `ArtKit_v1.blend`.
- Ten individual FBX files named `ART_*.fbx`.
- Three contact sheets under `renders\`.
- Total reported 2,342 triangles.
- Meshes and first-pass counts: branching coral 288; plate coral 320; brain coral 320; tube coral 192; heavy arch 260; slender arch 260; cave entrance 342; three kelp forms 120 each.
- Materials include orange `#FF9650`, yellow `#FFD75A`, purple `#A06EE6`, pink `#FF78A0`, teal rock `#2D5F69`, sand rock `#C9B48A`, cave shadow `#1E3A46`, green kelp `#3FA66A`, light green kelp `#7ED67A`; unused cyan `#5AE1E6`.
- Claude judged this first pass too procedural/basic for final art. Preserve it as the original version.

## ArtKit_v2 (latest checkpoint)

Claude reports:
- Created a separate collection called `ArtKit_v2`.
- Refined nine of the meshes.
- The tube coral was not included in the refinement list; it was carried over unchanged from v1 to complete the ten-mesh set.
- Saved `ArtKit_v2.blend`.
- Saved ten FBX exports.
- The next operation was to render each mesh individually from front, side, and three-quarter views, then create a contact sheet of the complete kit.
- Usage limit ran out during this rendering stage. It is not confirmed whether any renders were completed.
- No Roblox upload was reported.

**Exact output folder for v2 was not included in the latest report.** Ask Claude to verify the exact file path on disk rather than assuming it. Do not overwrite any v1/v2 files.

## Exact next actions after Claude becomes available

1. Reopen or inspect the existing `ArtKit_v2.blend`. Do not rebuild the models.
2. Confirm `Recovered_CoralAssets` remains present and the v1 artifacts remain unchanged.
3. List the exact v2 folder path and the ten FBX filenames; confirm each file exists and has nonzero size.
4. Finish the pending renders: each mesh from front, side, and three-quarter views, close-framed so the geometry is clearly visible. Also make a readable full-kit contact sheet.
5. Save renders into a dedicated v2 renders folder without replacing v1 contact sheets.
6. Report per-mesh triangle counts and palette hex values, clearly distinguishing the nine refined meshes from the unchanged tube coral.
7. Show the renders and a Blender scene screenshot to the owner for visual review.
8. Stop for owner review before Roblox asset upload.
9. After review and explicit upload approval, plan a side-by-side `Prototype_Shallows_v2` using the accepted meshes; preserve current `Prototype_Shallows`, Lobby, CoralAssets, and backups.
10. Continue with new lobby and polished UI prototypes, then gameplay completion and remaining full-game systems according to TASKS.md.

## Current Roblox implementation context

- Place ID: `133167205383260`.
- Workspace previously included Lobby, Prototype_Shallows, CoralAssets, Terrain, and Camera.
- Prototype_Shallows had 32 BLOCKOUT_Kelp cylinders.
- Lobby had 161 parts and was rejected by the owner as poor quality.
- MainHUD contains only starter CoinLabel and ToastLabel, not finished UI.
- Starter capture system and RequestInventory event exist according to Claude reports, but real capture/reward/respawn and observable snapshot round-trip have not been verified by the owner.
- Existing lobby and lighting backups must be preserved.
- No Roblox upload or publish has been approved.

## Approval boundaries

Routine Blender modeling, local exports/renders, creating side-by-side prototypes, and ordinary script implementation may proceed without asking for approval at each minor step.

Explicit approval is required before:
- Uploading any new assets to Roblox.
- Deleting backups or existing map/assets.
- Replacing the current lobby or Shallows with new versions.
- Publishing the experience.
- Spending Robux or creating/configuring paid products.
- Making irreversible player-data/economy changes or changing repository access.

Never claim an asset is in Roblox if it exists only in Blender/local files. Distinguish built, saved, exported, rendered, uploaded, imported, and Play-tested states.

## What ChatGPT should do when the owner returns

1. Read CURRENT_HANDOFF.md, TASKS.md, and PROJECT_STATE.md.
2. Ask the owner for Claude's next report or visual renders when available.
3. Review the visual quality against GAME_DESIGN.md.
4. Update GitHub only with evidence actually reported or inspected.
5. Prepare the next Claude task without pretending to control Claude's usage limits or local machine.


## Visual-style lock and multi-model collaboration

The owner reconfirmed the desired target: **cartoony, playful, colorful, and genuinely playable**. All visual/environment/UI work must follow STYLE_GUIDE.md. The style cannot be guaranteed by prose alone; enforce the visual acceptance gates with actual Blender renders, Roblox in-game screenshots at normal player scale, mobile-sized UI review, and owner approval.

ChatGPT can work directly with the private GitHub repo for docs, design, script drafting, and code review. Claude currently operates the local Blender and Roblox Studio MCP tools. Other models can contribute independently if they have repository/file access and suitable tools, but they are not automatically connected to Claude's MCP session. Only one agent may modify the live Roblox Studio place at a time. Use versioned files/branches and a single Studio integration operator.


## Owner clarification: walkable cartoon world, hoverboards, and left-side simulator UI (2026-12-20)

This is a core design change and overrides all earlier swimming/dive language in older messages and sections:

- The game remains underwater-themed and fully cartoony/colorful, but **players walk and run on solid, walkable seabed paths**. Players do not swim underwater.
- Do not implement player swimming locomotion, oxygen meters, realistic underwater physics, or dive timers as core mechanics.
- Creatures may swim/float as NPCs.
- Hoverboards are a key traversal and progression feature. Players unlock/equip/ride boards across walkable zones; include mount/dismount, steering, boost, braking, board styles/trails, and balanced upgrades.
- The UI should have an original simulator-style vertical menu on the **left side**: Shop, Gamepasses, Hoverboards, Inventory, Collection, Skills, Zones/Worlds, Quests, Settings.
- Gamepasses panel should display clear benefits and use official Roblox purchase prompts. Do not invent IDs/prices; server-check ownership; optional paid advantages must not make free progression miserable.
- For visual approval, show walking, hoverboard riding, zone gates, the left menu, and Gamepasses panel in actual Roblox gameplay on desktop and mobile.

### Revised next steps after ArtKit_v2 preview
1. Finish/verify the pending ArtKit_v2 renders, show close-up images and full-kit sheet.
2. Get the owner's visual review.
3. Build side-by-side Prototype_Shallows_v2 around walkable ground routes, landmarks, capture areas, hoverboard paths, and no swim mechanics.
4. Design and test the left-side simulator navigation and Gamepasses/Hoverboards panels early in the vertical slice.
5. Build the new hub and remaining zones to this same ground-based cartoon design.


## Explicit mechanics override for next Claude session

The owner clarified that ABYSS is an underwater-themed **walkable simulator/adventure**, not an underwater-swimming game. This overrides earlier "dive", "swim", "oxygen", and "depth rating" descriptions:

- Players walk/run normally on solid seabed paths, platforms, terraces, caves, ruins, and fantasy islands.
- No player swimming mechanics, swimming controls, oxygen meters, realistic underwater physics, or dive timers.
- Creatures may swim/float as ambient NPCs.
- Hoverboards are a key progression and traversal feature. Players unlock, equip, ride, customize, boost, brake, and dismount them on walkable paths.
- Add a colorful simulator-style vertical navigation menu on the LEFT with Shop, Gamepasses, Hoverboards, Inventory, Collection, Skills, Zones/Worlds, Quests, and Settings.
- Add a dedicated Gamepasses panel with clear benefits and official Roblox purchase prompts. Never invent GamePass IDs or prices; verify ownership server-side. Maintain meaningful free progression.
- New Shallows and hub prototypes must be designed for foot movement and hoverboard paths, not swimming.
- Screenshots for owner review must show walking, hoverboard use, zone portals, left menu, and Gamepasses panel.


## New detailed specs for implementation

Before the first hoverboard or simulator UI implementation, read:
- HOVERBOARD_SPEC.md
- SIMULATOR_UI_SPEC.md

These define walking/hoverboard traversal and the left-side menu/Gamepasses/Hoverboards UI at a level suitable for implementation and testing. They override any older references to swimming, oxygen, or dive timers.


## ChatGPT work completed in this session (2026-12-20)

- Verified private GitHub repository access. The connected integration has admin, maintain, pull, push, and triage permissions on unknown534g/ABYSS.
- Checked available tool connections. No direct Roblox Studio MCP, Blender MCP, Claude API, or Gemini API tool is available in this ChatGPT session. Claude remains the local Studio/Blender builder.
- Context7 and Superpowers connections were confirmed by the owner on 2026-12-20. Context7 was used to check current Roblox Creator Hub security and Gamepass documentation. Figma remains optional and is not connected.
- Created HOVERBOARD_SPEC.md with movement states, controls, board progression, server validation, UI requirements, feedback, and test acceptance.
- Created SIMULATOR_UI_SPEC.md with the left-side simulator rail, Gamepasses panel, Hoverboards panel, other UI screens, mobile behavior, and visual acceptance.
- Tightened the Game Design and task roadmap to remove older diving/suit/oxygen assumptions and align with the owner's walkable-world/hoverboard/gamepass direction.
- Created GitHub issue #1: https://github.com/unknown534g/ABYSS/issues/1

### Next ChatGPT action
When Claude returns with ArtKit_v2 renders, inspect the screenshots/paths and review the quality against STYLE_GUIDE.md. Keep the build order: ArtKit preview -> owner review -> Shallows_v2 -> hoverboard prototype and simulator UI in Roblox -> new hub -> full game systems. Do not claim to control Claude's usage limit or local MCP session.


## Latest owner directive — complete replacement world (highest priority)

The owner explicitly clarified that the current map is NOT the map ABYSS will use. This overrides older handoff language that could be interpreted as merely polishing the old Lobby or waiting for approval before beginning the new stage construction.

- Treat `Workspace.Lobby` and `Workspace.Prototype_Shallows` as deprecated legacy prototypes, not final content.
- Do not copy their layout, geometry, composition, portal placement, or design language.
- Create a completely new world under `Workspace.ABYSS_V2_World` (or a documented equivalent): a new Hub/Lobby plus all six stages described in `WORLD_REBUILD_SPEC.md`.
- Build the new Hub as the intended v2 default spawn destination and make the loading screen transition into it.
- Build all six stages: The Shallows, Coral Gardens, Kelp Forest, Sunken Ruins, The Deep, and Abyssal Trench. Each needs its own recognizable layout, landmark, routes, creature habitats, quest/objective area, and exit/return route.
- The world must be colorful, high-quality cartoon low-poly, handcrafted, detailed, and readable. No primitive blockout or recolored old map as final.
- Continue autonomously through the build. Show actual in-game screenshots and Play-test results at meaningful milestones. Do not ask for approval after every normal reversible step.
- Preserve the old hierarchy and backups; do not delete legacy content or publish without explicit approval.

### Exact next session sequence

1. Reopen the latest project state and confirm the correct Roblox place and current branch.
2. Confirm the loading screen files exist, save them, and do one short Play test: capture the early fully opaque screen, then the finished fade into the new Hub once it exists. Do not spend the full session redesigning a loading screen that is already built.
3. Verify ArtKit_v2 files/exports and finish any missing close-up renders. Reuse valid existing assets.
4. Immediately start the new Hub and new Shallows in `ABYSS_V2_World`, using the full requirements in `WORLD_REBUILD_SPEC.md`. Do not wait for an owner preview before beginning this construction.
5. Establish the final quality bar with actual Roblox player-scale views, then build Coral Gardens, Kelp Forest, Sunken Ruins, The Deep, and Abyssal Trench. Do not stop after the Hub or Shallows prototype.
6. Connect the six gates, stage progression, spawn/return behavior, and hoverboard-friendly routes.
7. Update this handoff with exact completed Studio instances, saved files, screenshots, and tests. Clearly state what remains.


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


## Latest Studio report — Hub blockout and terrain diagnosis (2026-12-20)

Owner relayed Claude's latest report. Treat these as reported observations, not independently verified by ChatGPT:

- New Hub is under `Workspace.ABYSS_V2_World`; earlier Edit-mode inspection reported 22 Models / 22 MeshParts, subsequently unwrapped into 22 anchored mesh children.
- The Hub's six portal pads/arches and stacked-cylinder placeholder landmark are explicitly rejected by the owner. Do not continue polishing this composition. Replace it with the no-portals modern simulator-town direction in `MODERN_SIMULATOR_VISUAL_SPEC.md`.
- Claude reported that unanchored inserted mesh parts fell into the void; anchoring them made all 22 survive one Play test.
- Claude then found the Hub's FillBall sand base (centered around y=-26, radius 84) buried the plaza/terraces and prevented player ground contact. He was about to clear/rebuild terrain within the Hub bounds when the usage limit was reached.
- The Hub's player spawn is not yet verified; the legacy Lobby spawn was still active in the last report.
- No reliable final Play test or usable screenshots have been supplied. Shops, hoverboard showroom, creature gallery, upgrade area, quest area, and six finished zones are not complete.
- The legacy Lobby and Prototype_Shallows remain preserved and must not be deleted.

### Resume instruction

Read `CLAUDE_TASK.md` first. It contains the bounded immediate execution sequence. `MODERN_SIMULATOR_VISUAL_SPEC.md` is the authoritative Hub art direction. Older portal-plaza instructions are superseded. Do not repeat the prior diagnostic loop; fix the reported terrain obstruction, anchor meshes, establish the Hub spawn, and perform bounded verification before continuing visual rebuilding.
