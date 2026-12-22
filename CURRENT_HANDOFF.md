# QuipClub — Current Handoff

Date: 2026-12-22  
Branch: `game/quipclub-ui-party`

## Product
QuipClub is a UI-only 2–8 player Roblox social party game. The first complete mode is Guess My Answer. No 3D map, movement, Blender pipeline, creatures, hoverboards, or ABYSS content applies.

## Repository
QuipClub root instructions and specifications are available. `default.project.json` defines a blank QuipClub hierarchy and contains no old ABYSS placeId/gameId. The original `feature/v2-vertical-slice` branch remains unchanged.

## Studio reset
Not yet performed or verified. Follow `MEMORY_AND_STUDIO_RESET.md`: back up the old place locally, clear only ABYSS-specific content from the active local Studio place, save a separate local QuipClub place, and do not publish to the old ABYSS universe.

## Claude memory
Not verified. Remove only ABYSS-specific project memories if supported by Claude's memory controls. If unavailable, report the limitation and use QuipClub docs as the sole source of truth.

## Next
Read `CLAUDE_TASK.md` and `CLAUDE_START_PROMPT.md`. Complete Stage 0 safely, then build the responsive home/lobby UI and the first end-to-end Guess My Answer session.
