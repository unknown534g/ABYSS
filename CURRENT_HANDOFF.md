# ABYSS - Current Handoff

**Last updated:** 2026-12-20  
**Repository:** https://github.com/unknown534g/ABYSS  
**Roblox place:** 133167205383260  
**Primary implementer:** Claude (Roblox Studio + Blender MCP)  
**ChatGPT role:** maintain shared GitHub state, plans, review, and technical handoffs.

## Immediate checkpoint

Claude's five-hour usage limit has now run out. An earlier notice said it resets at 5:20 AM. Check the current Claude interface for the actual reset/availability. Do not assume it has reset.

**Most recent local work:** Claude reports it created ArtKit_v2 in Blender, saved ArtKit_v2.blend, and exported ten FBX files. It was about to render each mesh from front, side, and three-quarter views and create a full-kit contact sheet when its usage limit ran out. Render completion is unconfirmed.

**Do not rebuild ArtKit_v2.** Resume by verifying the existing .blend and FBX files, finish the pending renders, and show the visual results to the owner.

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
