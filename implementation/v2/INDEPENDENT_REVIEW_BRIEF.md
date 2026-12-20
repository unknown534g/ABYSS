# Independent code review brief: ABYSS v2 vertical slice

Review the code in this folder as a senior Roblox/Luau engineer. Inspect the complete source and surrounding repository contracts. Do not assume it is running in Studio. Do not rewrite the product design.

## Files

- src/shared/Config.lua
- src/shared/CreatureCatalog.lua
- src/server/DataService.lua
- src/server/CaptureService.lua
- src/server/Main.server.lua
- src/client/Main.client.lua

## Highest-priority review areas

1. Luau syntax, strict typing, Roblox API correctness, and lifecycle behavior.
2. DataStore UpdateAsync callback purity/retries and custom session-lease correctness.
3. Cross-server contention, lease expiration, clock skew, rapid rejoin, player-instance ownership, stale server writes, crash recovery, DataStore throttling, and BindToClose.
4. Profile sanitization, schema evolution, UIDs, size limits, data loss/duplication, and failed load/save behavior.
5. Capture exploits involving ProximityPrompt abuse, range spoofing, line of sight, dead characters, tag lifecycle, simultaneous captures, and reward duplication.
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

Do not assume the custom session-lease code is production-safe merely because it uses UpdateAsync. Review the algorithm for lock contention, callback re-execution, ownership mismatch, clock skew, expiration, and lifecycle races. Recommend a mature maintained profile/session library if the custom approach is not demonstrably robust.
