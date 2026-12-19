# Independent code review brief: ABYSS v2 vertical slice

Review the code in this folder as a senior Roblox/Luau engineer. Do not assume it is running in Studio. Do not rewrite the product design.

## Files to review

- `src/shared/Config.lua`
- `src/shared/CreatureCatalog.lua`
- `src/server/DataService.lua`
- `src/server/CaptureService.lua`
- `src/server/Main.server.lua`
- `src/client/Main.client.lua`

## Review goals

1. Find Luau syntax, type, and Roblox API errors.
2. Find exploitable paths, race conditions, reward duplication, spoofable values, or missing server validation.
3. Review DataStore failure behavior, save ordering, shutdown handling, and session-conflict risks.
4. Review remote throttling and client/server responsibilities.
5. Check whether model tagging, prompt binding, respawn behavior, and cleanup are robust.
6. Check client HUD behavior on respawn and mobile aspect ratios.
7. Separate launch blockers from improvements that can wait.

## Constraints

- Players walk on solid ground; no swimming or oxygen mechanics.
- No GamePass IDs, Robux prices, or purchase code should be introduced.
- Do not claim a test passed unless you ran it in Roblox Studio.
- Do not modify the live Roblox place.
- Return findings with severity, exact file and line, reason, and a concrete fix.
- If no issue is found in an area, say it was reviewed but not runtime-tested.
