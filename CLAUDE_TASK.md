# CLAUDE TASK — ABYSS CURRENT EXECUTION

**Read this file first.** This is the single current task entry point. For visual decisions, `MODERN_SIMULATOR_VISUAL_SPEC.md` is authoritative over older portal/lobby wording. Before making visual decisions, open `VISUAL_REFERENCE_BOARD.md` and inspect the embedded game screenshots.

## Current objective

Fix the existing new Hub's basic playability, then replace its rejected blockout appearance with the modern simulator-town direction in `MODERN_SIMULATOR_VISUAL_SPEC.md`, using `VISUAL_REFERENCE_BOARD.md` as a concrete visual benchmark. The current Hub is reported to exist in Edit mode with 22 inserted meshes, but its terrain/collision and player spawn have not been verified. Do not assume it works.

## One bounded execution sequence

1. Inspect the exact current Studio state once. Preserve all unsaved work and the old `Lobby` and `Prototype_Shallows`.
2. Stop Play mode. Fix the Hub ground locally within its designated bounds only. The previous report identified a FillBall sand base burying the walkable plaza; verify and correct that specific obstruction. Ensure mesh assets are anchored.
3. Add a safe Hub spawn point and route the new player spawn to it. Disable the legacy Lobby spawn, but do not delete the legacy Lobby or backups.
4. Save the place.
5. Run one fresh Play test. Verify the Hub meshes remain, the character spawns safely, and the player can walk across the plaza and main path. If this fails, fix the specific failure, then run one final verification test. Do not loop Play/Stop diagnostics.
6. Once the Hub is playable, stop extending the current portal-blockout design. Rebuild its visual composition according to `MODERN_SIMULATOR_VISUAL_SPEC.md` and the screenshot references in `VISUAL_REFERENCE_BOARD.md`: no portals, no empty pads, no generic pillar arches. Build a cohesive connected simulator town with actual modeled service buildings and a strong landmark.
7. Use Blender ArtKit_v2 assets already available locally. Do not rebuild valid assets. Routine local Blender modeling, renders, exports, and reversible Studio work may proceed. Do not spend Robux, publish, or perform paid uploads.
8. Add actual in-world service destinations: Shop, hoverboard showroom/test loop, creature gallery, upgrades/skills, quests/daily rewards, and six physical zone routes. No fake buttons or empty pads.
9. Capture actual Roblox Studio screenshots at spawn and ground level. Compare them against the reference board for composition, polish, density, color, and readability. Report exact work, test result, and remaining work.

## Hard constraints

- The old `Workspace.Lobby` and `Workspace.Prototype_Shallows` are rejected legacy content. Preserve them unchanged as rollback/reference. Do not use their layout as the new design.
- No portal pads, portal arches, or six-portal plaza. Older repository documents may contain these requirements; this task and `MODERN_SIMULATOR_VISUAL_SPEC.md` supersede them.
- No visible primitive blockout parts as final art.
- Players walk/run on solid ground. No underwater swimming locomotion, oxygen meter, or dive timer.
- Do not copy Pet Simulator 99 assets, exact layouts, UI, icons, or branding. Use the reference board only for broad quality and presentation standards.
- Do not delete backups, publish, spend Robux, configure paid products, or use production DataStores.
- Do not spend the session repeatedly starting/stopping Play, re-reading the same documents, or writing plans. Execute the sequence and save checkpoints.
- Never claim completion from hierarchy counts alone. Supply actual screenshots and Play-mode evidence.

## Source of truth order

1. This file for the immediate task and execution order.
2. `MODERN_SIMULATOR_VISUAL_SPEC.md` for current Hub design and visual acceptance.
3. `VISUAL_REFERENCE_BOARD.md` for concrete screenshot references and visual comparison criteria.
4. `GAME_DESIGN.md`, `STYLE_GUIDE.md`, `SIMULATOR_UI_SPEC.md`, and `HOVERBOARD_SPEC.md` for game systems and style.
5. `PROJECT_STATE.md` and `CURRENT_HANDOFF.md` for verified project facts, not as permission to ignore this task.
6. Older instructions that request portal plazas are superseded.

Before ending a session, update `PROJECT_STATE.md`, `CURRENT_HANDOFF.md`, and `implementation/v2/STATUS.md` with evidence-based facts. Keep this task file current and concise.
