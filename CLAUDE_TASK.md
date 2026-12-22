# CLAUDE TASK — QUIPCLUB

**Read this file first. It is the only active task entry point.** This branch starts a new game. The former ABYSS project is retired on this branch and must not influence the new game.

## Product

Working title: **QuipClub**  
Tagline: **Your crew. Your answers. Your chaos.**  
Genre: UI-only multiplayer social party game for Roblox.  
Player count: 2–8 per server.  
Camera/gameplay: no walkable map, no character movement, no 3D environment. The experience is played through a full-screen, responsive 2D interface.

Read, in order:
1. `README.md`
2. `AGENTS.md`
3. `SOCIAL_GAME_DESIGN.md`
4. `UI_DESIGN_SYSTEM.md`
5. `TECHNICAL_ARCHITECTURE.md`
6. `CONTENT_SAFETY.md`
7. `IMPLEMENTATION_ROADMAP.md`
8. `MEMORY_AND_STUDIO_RESET.md`
9. `PROJECT_STATE.md`
10. `GAME_PSYCHOLOGY_RESEARCH.md`
11. `MONETIZATION_SPEC.md`
10. `GAME_PSYCHOLOGY_RESEARCH.md`
11. `MONETIZATION_SPEC.md`

Do **not** read or follow the old ABYSS documents, scripts, map specs, creature specs, simulator specs, Blender instructions, or asset references. They are legacy material only. This file and the QuipClub documents above supersede them.

## Immediate execution order

### Stage 0 — Reset safely
1. Confirm the connected Roblox Studio place and verify its identity.
2. Save a full local backup of the old ABYSS place as `ABYSS_Pre_QuipClub_Reset.rbxlx` or `.rbxl` under `C:\Users\selim\ABYSS_Assets\_LegacyBackup\`. Confirm the file exists, is non-empty, and can be reopened/validated.
3. Create a separate local working copy named `QuipClub.rbxlx` using Studio's Save to File As (or equivalent). Close/disconnect the original cloud ABYSS place and open the local QuipClub copy.
4. Verify the active Studio document is the local QuipClub copy before clearing anything. Do not modify, save, publish, or overwrite the old cloud ABYSS experience.
5. Clear ABYSS-specific instances and scripts from the local QuipClub copy only. Remove the old map, terrain, models, old RemoteEvents, scripts, GUIs, folders, and ABYSS-specific runtime setup. Keep only minimal default infrastructure needed to create QuipClub.
6. Do not delete the user's local ABYSS source folder, original Blender files, FBX files, uploaded account assets, or backups. Clear only instances/references in the local QuipClub place.
7. The old Roblox place ID `133167205383260` and universe/game ID `10790568813` belong to ABYSS. **Never publish QuipClub to that existing experience.** A new QuipClub Roblox experience must be created/selected before any future publish; owner approval is required.
8. If Claude's persistent memory feature is available, remove only ABYSS-project-specific memories and replace them with QuipClub. If persistent memory cannot be edited from this session, say so plainly and follow this repository as the sole source of truth. Do not claim memory was deleted unless verified.

### Stage 1 — Build the UI foundation
1. Set up the new Rojo hierarchy from `default.project.json` and create clean source folders under `src/`.
2. Build the full-screen QuipClub interface, design tokens, responsive layout, navigation, loading state, and accessible input states.
3. The first screen must already look like a polished released game, not a Roblox template or default ScreenGui.
4. Create the party lobby flow: host/quick play, player roster, invite affordance, mode/pack selection, and ready/start states. Do not fake a working invite or room code if its backend is not implemented.

### Stage 2 — Build one complete playable mode
Implement **Guess My Answer** end to end before building more modes:
1. 2–8 players in one server session.
2. A rotating Spotlight player privately answers a curated multiple-choice prompt.
3. Other players predict the Spotlight player's answer without seeing it.
4. Reveal the real answer and predictions simultaneously.
5. Award points on the server, rotate the Spotlight player, and continue for the configured rounds.
6. Handle joins/leaves, host departure, timeout, invalid/duplicate input, and session end.

A polished, correct mode is more important than four unfinished modes.

### Stage 3 — Add modes after the first mode passes
Add Majority Rules, This or That, and Most Likely To only after the core mode is tested. Keep all prompts curated and friendly. See `CONTENT_SAFETY.md`.

### Stage 4 — QA and polish
Test with Roblox Studio's local server and multiple clients. Verify server-authoritative scoring, UI layouts at desktop and mobile aspect ratios, all session transitions, and error states. Capture actual Studio screenshots and video only if available. Do not claim a test that was not run.

## Non-negotiable constraints
- UI-first 2D experience. No Blender, meshes, terrain, 3D lobby, portals, pets, hoverboards, exploration, or character movement.
- Never reuse ABYSS assets, scripts, game systems, or visual identity.
- Use native Roblox UI instances and original UI composition; do not use random free models or default Roblox menu styling.
- Do not copy another game's branding, exact UI, icons, layouts, or prompt text.
- No free-text player-generated prompts in the MVP. Use curated content only.
- No custom chat system. Use Roblox platform features only where appropriate.
- No paid APIs, paid assets, asset uploads with fees, Robux spending, gamepasses, or Developer Products during the MVP.
- Follow `MONETIZATION_SPEC.md`: no artificial result waits, pay-to-skip reveals, pay-to-win, paid random rewards, false urgency, or pressure-based purchases. Consider only optional, transparent cosmetics/fixed-content purchases after the free game is proven fun.
- Do not publish. Do not change or overwrite the old ABYSS live experience.
- Back up before resetting. Never delete the only copy of user assets or backups.
- Make actual changes. Avoid repeated inspection loops and long theoretical plans.
- Save checkpoints and report exact files/instances changed, tests run, evidence, and remaining work.

## First deliverable
A new QuipClub local place with the old ABYSS content removed from the active Studio workspace, a beautiful responsive home/lobby UI, a functioning 2–8 player party session, and one complete Guess My Answer round loop. Do not expand scope before this works.
