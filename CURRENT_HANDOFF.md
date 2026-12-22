# QuipClub — Current Handoff

Date: 2026-12-22  
Branch: `game/quipclub-ui-party`

## Current product
QuipClub is a UI-only 2–8 player Roblox social party game. The first complete mode is Guess My Answer. There is no 3D map, movement, Blender pipeline, creatures, hoverboards, or ABYSS content.

## Repository preparation
- QuipClub root instructions and specifications have been added.
- Rojo default project hierarchy is a blank QuipClub hierarchy with no old ABYSS placeId/gameId.
- Old root-level ABYSS documents are deprecated; QuipClub specs are authoritative.
- The original `feature/v2-vertical-slice` branch has not been changed.

## Studio reset status
Not yet performed or verified in this handoff. Claude must follow `MEMORY_AND_STUDIO_RESET.md`:
1. Verify the connected place.
2. Save and validate a full local backup.
3. Clear old ABYSS instances/scripts only from the active local Studio place.
4. Do not delete local source files, uploaded account assets, or backups.
5. Do not publish to the old ABYSS universe.
6. Save a separate local `QuipClub.rbxlx` file.

## Claude memory status
Not verified. Claude must remove only ABYSS-specific project memories if its memory controls support this. If it cannot, it must report that limitation truthfully and use the QuipClub repository instructions as the sole source of truth.

## Next action
Read `CLAUDE_TASK.md` and `CLAUDE_START_PROMPT.md`. Complete Stage 0 safely, then build the responsive home/lobby UI and the first end-to-end Guess My Answer session.
