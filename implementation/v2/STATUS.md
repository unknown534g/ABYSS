# ABYSS v2 implementation status

Updated: 2026-12-20

## Implemented in the source branch

- Isolated v2 source pack for the first capture-and-collection slice.
- Four data-driven Shallows creature definitions. Catalog records are frozen.
- Server-authoritative capture using CollectionService tags, catalog-controlled catch chance/rewards, player cooldown, living-character checks, server distance validation, and line-of-sight raycast.
- Per-creature capture lock and prompt/tag/model lifecycle cleanup.
- Server-owned coins and collection records with snapshot remotes.
- Pinned ProfileStore dependency (upstream commit recorded in `vendor/README.md`, Apache 2.0 license included) for player profile sessions, session locking, autosaving, conflict handling, retries, and shutdown saving.
- ABYSS DataService adapter with profile ownership, schema validation, bounded data sanitization, duplicate UID handling, guarded ProfileStore loading, server-only reward mutation, and session-end handling.
- Studio defaults to ProfileStore.Mock. Real persistence is only enabled by setting `UseMockDataStoreInStudio = false` in a separate test place.
- Temporary responsive functional HUD with stale-toast timer protection.
- Python source-contract tests and GitHub Actions source-check workflow.
- Gemini review workflow now skips cleanly when the required API credential is absent; the review itself has not run because `GEMINI_API_KEY` is not configured.

## Not verified

- No source file has been installed into Roblox Studio by this branch.
- No Luau strict type analysis has been run.
- The latest source-contract CI run on the prior ProfileStore adapter revision failed because a test still referenced the old custom-lock schema expression. That assertion was updated for ProfileStore, and a final CI rerun on the newest commit has not yet been observed.
- No Roblox Play-mode test, multiplayer test, or real DataStore persistence test has been run.
- No independent Gemini review has been completed.
- No final map, approved art, finished simulator navigation rail, full collection UI, hoverboard system, upgrades, quests, trading, Gamepasses, or 24-creature content set has been implemented in this slice.

## Not launch-ready

The ProfileStore dependency is pinned and included with its license, but the ABYSS integration adapter still needs Studio and separate-test-place verification. The default Studio mock is intentionally non-persistent. Keep the isolated test DataStore name. The functional HUD and ProximityPrompt are placeholders.

## Next gates

1. Confirm green source-contract and StyLua checks on the latest commit.
2. Complete Gemini's independent review once a supported API credential is configured.
3. Have Claude integrate only into isolated v2 folders in Studio, preserving the existing map and backups.
4. Run Play-mode functional, multiplayer, and separate-test-place persistence tests.
5. Continue the art-first side-by-side hub/Shallows prototype. Do not upload assets or replace the old map without owner approval.
