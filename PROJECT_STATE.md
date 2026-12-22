# QuipClub — Project State

Last updated: 2026-12-22  
Branch: `game/quipclub-ui-party`  
Status: **Documentation and project reset prepared; Studio reset and implementation not yet verified.**

## Product decision
The former ABYSS underwater simulator concept is retired on this branch. The new working title is **QuipClub**, a 2–8 player, UI-only social party game. No 3D map, movement, Blender, creatures, hoverboards, or exploration systems are part of the new product.

## Roblox destination safety
The previously connected ABYSS place was `133167205383260` in universe/game `10790568813`. These IDs are legacy ABYSS identifiers. They must not be used for QuipClub publishing. The new project mapping intentionally contains no placeId or gameId.

Claude must back up the old place locally, clear ABYSS-specific content from the active Studio workspace, and save a separate local QuipClub place file. Do not publish to the old experience. Create/select a new QuipClub experience before any future publish; publishing requires the owner's approval.

## Current verified repository state
- A new isolated branch `game/quipclub-ui-party` has been created from `feature/v2-vertical-slice`.
- Root task and contributor documents are being replaced with QuipClub instructions.
- New product, UI, technical, content-safety, and roadmap specifications are being added.
- `default.project.json` will no longer map the old ABYSS place.
- Old ABYSS documentation and source files may remain in this branch for historical continuity, but are explicitly deprecated and must not be loaded or followed. The original branch remains unchanged.

## Not yet verified
- The ABYSS place has not yet been backed up or cleared in Roblox Studio.
- Claude's persistent memory has not been cleared. Claude must attempt to remove only ABYSS-specific project memories if its memory controls support this. If not, it must report the limitation and follow this branch's instructions.
- No QuipClub UI or gameplay code has been implemented or tested.
- No new QuipClub Roblox experience has been created.
- No publishing has occurred.

## Next milestone
Complete the safe local Studio reset, establish the new Rojo hierarchy, and build the responsive QuipClub home/lobby screen. Then implement the complete Guess My Answer loop with two or more Studio test clients.
