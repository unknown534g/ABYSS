# QuipClub — Development Toolchain

## Current source layout
`default.project.json` defines an intentionally blank DataModel hierarchy:
- ReplicatedStorage.QuipClub.Shared
- ReplicatedStorage.QuipClub.Remotes
- ServerScriptService.QuipClub
- StarterGui.QuipClubUI
- StarterPlayer.StarterPlayerScripts.QuipClubClient

Create and organize Luau source in a clean `src/` directory, then map it through Rojo as implementation is added. Do not map the old `implementation/v2` ABYSS code.

## Studio workflow
- Back up the former ABYSS place locally before clearing it.
- Develop a separate local QuipClub place.
- Use Studio's multi-client test mode for 2–8 player session tests.
- Do not publish to the old ABYSS place/universe.
- A new QuipClub experience must be selected before any future publish; owner approval is required.

## Tools
Use Roblox Studio, Luau, and Rojo where appropriate. Blender is not part of this project. The game is UI-only.
