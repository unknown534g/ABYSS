# QuipClub — Project State

Last updated: 2026-12-22  
Branch: `game/quipclub-ui-party`  
Status: **Repository preparation complete; local Studio reset and implementation not yet verified.**

## Product decision
The former ABYSS underwater simulator concept is retired on this branch. The new working title is **QuipClub**, a 2–8 player, UI-only social party game. No 3D map, movement, Blender, creatures, hoverboards, exploration, or simulator systems are part of the new product.

## Repository preparation completed
- Created isolated branch `game/quipclub-ui-party` from `feature/v2-vertical-slice`.
- Rewrote root project instructions, README, contributor rules, current handoff, AI workflow, toolchain, task list, and project state for QuipClub.
- Added product design, UI design system, technical architecture, content safety, roadmap, memory/reset checklist, name note, and Claude start prompt.
- Replaced old root-level ABYSS guidance/specifications with retirement notices or QuipClub-specific instructions.
- Replaced `default.project.json` with a blank QuipClub DataModel hierarchy and removed the old ABYSS placeId/gameId mapping.
- Added local Roblox place/backup files and build caches to `.gitignore`.
- The original `feature/v2-vertical-slice` and `main` branches have not been changed.

## Roblox destination safety
The previously connected ABYSS place was ID `133167205383260`, universe/game ID `10790568813`. These IDs are legacy ABYSS identifiers. They must not be used for QuipClub publishing.

Claude must first create and validate a local backup of the former place, then work only on a local copy. Do not save or publish the cleared QuipClub project back to the old ABYSS cloud experience. Do not create a new live experience or publish without owner approval.

## Not yet verified
- The ABYSS place has not yet been backed up or cleared in Roblox Studio.
- Claude's persistent memory has not been cleared. Claude must attempt to remove only ABYSS-specific project memories if its memory controls support this. If not, it must report the limitation and follow this repository as the sole source of truth.
- No QuipClub UI or gameplay code has been implemented or tested.
- No new QuipClub Roblox experience has been created.
- No publishing has occurred.

## Next milestone
Follow `MEMORY_AND_STUDIO_RESET.md` safely: verify the source place, save and validate a complete local backup, open a local copy, remove ABYSS-specific instances from that local copy, and save it as `QuipClub.rbxlx`. Then build the responsive home/lobby UI and implement the complete Guess My Answer loop with two or more Studio test clients.
