# Independent code review brief: ABYSS v2 vertical slice

Review the code in this folder as a senior Roblox/Luau engineer. Inspect the complete source, the pinned ProfileStore dependency, and surrounding repository contracts. Do not assume it is running in Studio. Do not rewrite the product design.

## Files

- `src/shared/Config.lua`
- `src/shared/CreatureCatalog.lua`
- `src/server/DataService.lua`
- `src/server/CaptureService.lua`
- `src/server/Main.server.lua`
- `src/client/Main.client.lua`
- `vendor/ProfileStore.luau`
- `vendor/README.md`

## Highest-priority review areas

1. Luau syntax, strict typing, Roblox API correctness, and lifecycle behavior.
2. Correct integration of ProfileStore APIs: StartSessionAsync cancellation, Reconcile, AddUserId, IsActive, EndSession, OnSessionEnd, autosave, and BindToClose.
3. Profile ownership, load/leave races, session end from another server, and safe handling of DataStore errors.
4. Profile sanitization, schema evolution, UIDs, size limits, data loss/duplication, and failed load/save behavior.
5. Capture prompt validation: server range checks, line of sight, living characters, tag lifecycle, simultaneous captures, and reward duplication.
6. Remote abuse, player snapshot data flow, memory cleanup, and mobile client behavior.
7. Test quality: distinguish source-contract tests and Luau parsing from Roblox Studio runtime tests.

## Project constraints

- Players walk on solid ground; no player swimming, oxygen, or dive-timer mechanics.
- Target art style is polished colorful cartoon low-poly.
- No GamePass IDs, Robux prices, or purchase code should be introduced.
- Do not claim tests passed unless logs or actual Studio sessions prove it.
- Do not modify the live Roblox place.
- Do not edit files or push commits. Post findings only.
- Categorize Critical / High / Medium / Low, cite exact file and line, explain the failure path, and provide a concrete fix.
- If no issue is found in an area, state that it was reviewed but not runtime-tested.

## Specific challenge

Do not approve the ProfileStore adapter merely because the dependency itself has session locking. Review ABYSS's wrapper for load cancellation, profile ownership, OnSessionEnd cleanup, PlayerRemoving release, Studio mock mode, data shape, and error handling. Identify any misuse of the library API and any migration/backup risks.
