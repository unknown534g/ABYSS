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

## Latest automated verification

- Commit tested: `d87971c36e30da889c10d40ac3ea2cdb0292c5fd`.
- GitHub Actions run [50560226965](https://github.com/unknown534g/ABYSS/actions/runs/50560226965): **success**.
- The `source-contract` job passed all Python source-contract tests.
- StyLua parse/format verification passed.
- Gemini Review workflow [50560226923](https://github.com/unknown534g/ABYSS/actions/runs/50560226923) completed successfully as a workflow, but the actual `Run Gemini code review` step was **skipped** because `GEMINI_API_KEY` is not configured. This is not an independent Gemini review.
- No Luau strict type analysis or Roblox Studio runtime test has been performed.

## Not verified

- No source file has been installed into Roblox Studio by this branch.
- No Roblox Play-mode test, multiplayer test, or real DataStore persistence test has been run.
- No independent Gemini review has been completed.
- The local ArtKit_v2 project, ten FBX exports, and pending renders still need direct on-disk verification by Claude.
- No final map, approved art, finished simulator navigation rail, full collection UI, hoverboard system, upgrades, quests, trading, Gamepasses, or 24-creature content set has been implemented in this slice.
- No custom ABYSS join/loading screen has been implemented yet; requirements are documented in `LOADING_SCREEN_SPEC.md`.

## Not launch-ready

The source checks passing does not mean the Roblox game is integrated or launch-ready. The ProfileStore adapter still needs Studio and separate-test-place verification. The default Studio mock is intentionally non-persistent. Keep the isolated test DataStore name. The functional HUD and ProximityPrompt are placeholders.

## Next gates

1. Have Claude resume from `CURRENT_HANDOFF.md` and `TASKS.md`; first verify the existing ArtKit_v2 files rather than rebuilding them.
2. Finish close-up multi-angle ArtKit_v2 renders and a readable contact sheet; keep v1 intact.
3. Build the new hub and Shallows side-by-side with existing maps, using the accepted cartoon low-poly direction and actual custom assets.
4. Integrate and Play-test the first capture slice in isolated v2 folders.
5. Continue through hoverboards, the left-side simulator UI, the remaining zones, creatures, progression, quests, persistence, multiplayer, and mobile support.
6. Do not upload assets, replace old maps, delete backups, configure paid products, spend Robux, or publish without explicit owner approval.
