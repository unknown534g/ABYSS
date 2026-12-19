# ABYSS v2 implementation status

Updated: 2026-12-20

## Completed in this branch

- Created an isolated v2 source pack for the first capture-and-collection slice.
- Added shared configuration and a data-driven starter creature catalog.
- Added server-side player profile loading, sanitization, capture rewards, and save wrappers.
- Added server-side tagged-creature prompt binding, distance checks, cooldowns, and catalog-based rewards.
- Added an isolated bootstrap that creates v2 remotes without renaming existing remotes.
- Added a temporary functional HUD for coins, collection count, and capture feedback.
- Added Studio integration, testing, and independent review briefs.
- Throttled snapshot requests and made the bootstrap handle players already present when it starts.
- Added capture locking, serialized saves with generation tracking, and parallel shutdown saves.
- Uses an isolated prototype DataStore name; session locking is still a launch blocker.

## Not completed / not verified

- No source file has been installed into Roblox Studio by this branch.
- No Luau typecheck or Roblox Play-mode test has been run.
- No DataStore persistence test has been run.
- No final creature art, map art, hoverboard, simulator navigation rail, upgrades, quests, trading, or Gamepasses are implemented here.
- Prototype persistence does not have cross-server session locking and is not launch-ready.
- The capture prompt re-enables on the same model; production creature spawning and respawning need a dedicated system.

## Next gate

Independent code review, then Claude's isolated Studio integration, then Play-mode functional tests. Keep all existing place content and backups intact.
