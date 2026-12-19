# Contributor instructions for ABYSS

These instructions apply to Claude, ChatGPT, Gemini, coding agents, and human contributors.

## Before working

1. Read README.md, STYLE_GUIDE.md, GAME_DESIGN.md, PROJECT_STATE.md, TASKS.md, AI_WORKFLOW.md, and CURRENT_HANDOFF.md.
2. Check the latest project state and confirm the correct Roblox place.
3. Identify whether the task is documentation-only, local source-code work, Blender work, or a Roblox Studio change.
4. Inspect existing objects and scripts before editing. If tools are unavailable, say so plainly.

## Product and quality direction

- ABYSS is intended to become a complete, polished multiplayer underwater exploration and creature-collection game.
- The target visual style is stylized cartoon low-poly, colorful and handcrafted, never photorealistic.
- The owner has rejected the current map/design/UI quality as insufficient. Existing map and HUD are prototypes, not final approved art.
- Build a new polished visual prototype alongside the existing world before proposing any destructive replacement.
- Use Blender for important custom meshes where practical. Plain cubes/default Parts are not acceptable as final visible environment or creature art.
- Each zone needs unique geometry, landmarks, palette, flora, creatures, and gameplay identity.
- UI must be coherent, polished, readable, responsive, and designed for mobile as well as desktop.
- Study quality references for inspiration, but never copy another game's assets, maps, branding, names, or UI.

## Editing and safety

- Only one AI assistant or person should actively modify the Roblox Studio place at a time.
- Make coherent, reviewable changes and test each milestone.
- Preserve backups and existing assets. Do not delete, overwrite, publish, or upload without explicit approval.
- The owner does not need to approve every normal implementation step. Continue through routine phases in TASKS.md.
- Stop and ask before publishing, spending Robux, configuring paid products, uploading Roblox assets, deleting backups, changing repository access, or making irreversible economy/data changes.
- Keep server-side validation for captures, inventory, currency, trading, unlocks, and purchases.
- Never trust client-provided prices, rewards, ownership, or progression.
- Do not add credentials or private tokens to source files or logs.

## Completion and handoff

At the end of every task:
1. List exact files, scripts, instances, meshes, and assets changed.
2. State what was tested and what was not tested.
3. Record errors, blockers, and remaining work.
4. Update PROJECT_STATE.md and TASKS.md when implementation status changes.
5. Update GAME_DESIGN.md only when the agreed design changes.
6. Save reviewed place changes where appropriate, but do not publish without owner approval.
7. Distinguish implemented, saved, tested, and verified. Never claim completion merely because code was drafted.


## Visual acceptance contract

All visual work must follow [STYLE_GUIDE.md](STYLE_GUIDE.md). The target is a colorful, playful, polished cartoon underwater adventure, not realism. Existing map and HUD are rejected prototypes. Create side-by-side replacements, show in-game evidence at player scale, and obtain owner review before replacing old content. A Blender render alone does not prove the asset works in Roblox. A model is not a finished game feature until its Play-mode behavior is tested.

## Multi-agent contract

Any model may contribute scoped plans, docs, scripts, code reviews, or visual critiques when it has access to the relevant files/tools. Do not assume one model can control another model's local MCP session. Only one designated agent may write to Roblox Studio at a time; currently Claude is the Studio/Blender operator. Use versioned files and separate branches/patches for parallel contributions, then review before integration.


## Owner's movement and interface clarification

- Players walk/run on solid ground in the underwater-themed world. Do not implement player swimming, oxygen meters, or dive timers as core gameplay.
- Hoverboards are a major traversal/progression feature; design mount/dismount, steering, boost, braking, skins/trails, unlocks, and server-validated ownership.
- Add a polished simulator-style left navigation rail with Shop, Gamepasses, Hoverboards, Inventory, Collection, Skills, Zones, Quests, and Settings.
- Gamepass benefits must be clearly displayed, Roblox purchase prompts used, ownership verified server-side, and no invented IDs/prices. Maintain meaningful free progression.
- Make the world walkable and playful; underwater is the visual theme, not a swimming control scheme.


## Detailed system specifications

Before implementing hoverboards or the simulator UI, read HOVERBOARD_SPEC.md and SIMULATOR_UI_SPEC.md. These are acceptance contracts, not optional suggestions. Players walk on ground; hoverboards are major traversal progression; the left-side menu includes Gamepasses and Hoverboards. Do not implement player swimming or oxygen/dive meters.
