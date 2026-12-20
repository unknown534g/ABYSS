# ABYSS v2 implementation status

Updated: 2026-12-20

## Implemented in the source branch

- Isolated v2 source pack for the first capture-and-collection slice.
- Four data-driven Shallows creature definitions.
- Server-authoritative capture using CollectionService tags, catalog-controlled catch chance/rewards, player cooldown, character/alive checks, server distance validation, and line-of-sight raycast.
- Per-creature capture lock and prompt/tag/model lifecycle cleanup.
- Server-owned coins and collection records with snapshot remotes.
- DataStore profile envelope with atomic UpdateAsync session lease acquisition, ownership-checked saves, lease heartbeat refresh, stale-lease fail-closed behavior, atomic final save/release, and bounded retry handling.
- Sanitization for finite/ranged balances, upgrades, timestamps, known creature IDs, and duplicate UIDs.
- Future/invalid schema versions fail closed. Schema 0 and unversioned legacy profiles are normalized only for the existing field shape.
- Player-instance ownership checks, closing state, load-race protection, and snapshot guards.
- Temporary responsive functional HUD with stale-toast timer protection.
- Python source-contract tests and GitHub Actions source-check workflow.
- Gemini CLI review workflow added to main. It requires a working supported Gemini API credential in the repository secret GEMINI_API_KEY; review execution is not yet confirmed.

## Not verified

- No source file has been installed into Roblox Studio by this branch.
- No Luau typecheck/analyzer has been run.
- GitHub CI's first observed source-contract run failed on one incorrect test expectation. The expectation has been corrected; a passing rerun is still required.
- StyLua parsing/verification has not yet been observed to complete.
- Gemini has not yet posted a review. The workflow run was still in progress when last checked.
- No Roblox Play-mode test, multi-server test, or DataStore persistence test has been run.
- No final map, approved art, finished simulator navigation rail, full collection UI, hoverboard, upgrades, quests, trading, Gamepasses, or 24-creature content set has been implemented in this slice.

## Not launch-ready

The custom session-lease implementation is experimental until an experienced Roblox engineer has reviewed it and real DataStore tests cover rapid rejoin, two-server contention, crashes, throttling, and shutdown. Keep the test DataStore isolated. The functional HUD and ProximityPrompt are placeholders.

## Next gates

1. Get green source-contract and Luau parser CI.
2. Complete Gemini's independent review and reconcile findings.
3. Have Claude integrate only into isolated v2 folders in Studio, preserving the existing map and backups.
4. Run Play-mode functional, multiplayer, and separate-test-place persistence tests.
5. Continue the art-first side-by-side hub/Shallows prototype. Do not upload assets or replace the old map without owner approval.
