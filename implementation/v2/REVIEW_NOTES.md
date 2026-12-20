# ABYSS v2 source review notes

Reviewer: ChatGPT source review
Date: 2026-12-20
Scope: static source inspection plus GitHub CI logs where available. No Roblox Studio runtime or Luau strict type analysis.

## Latest implementation changes

- Replaced custom hand-written DataStore session locking with the pinned ProfileStore library.
- Added the upstream ProfileStore ModuleScript at a fixed commit and included its Apache 2.0 license.
- Configured ProfileStore autosave and delegated session locking, conflict handling, retry behavior, and shutdown saving to the library.
- Made ProfileStore.Mock the default for Studio sessions so ordinary local testing cannot accidentally write to a live DataStore.
- Kept a separate `ABYSS_V2_PROFILESTORE_TEST_PlayerData` namespace for isolated persistence tests.
- Added profile schema checks before reconciliation, numeric bounds, known creature IDs, duplicate UID handling, and safe profile cloning.
- Added protected session-load error handling, profile ownership checks, session-end cleanup, and a kick when ProfileStore reports that a live player's session has ended unexpectedly.
- Added capture range, line-of-sight, living-character, tag, per-player cooldown, per-creature lock, and prompt/model cleanup checks.
- Added protected capture feedback sending so disconnect-time client delivery errors do not interrupt cleanup.
- Added the server-owned weighted spawn manager and fresh-instance respawn flow.
- Added a server-owned creature population service with zone-weighted selection, one active creature per tagged spawn point, template validation, fresh-instance respawn, and teardown cleanup.
- Changed successful capture to consume the spawned model instead of re-enabling one static creature instance.
- Improved the temporary HUD's viewport scaling and toast timer behavior.
- Added Python source-contract tests and a GitHub Actions workflow for source checks.
- Added a Gemini PR review workflow that skips cleanly when the credential is missing. The review step remains skipped until `GEMINI_API_KEY` is configured.

## Additional safety fix from independent static review

### High: real DataStore access was previously selected implicitly outside Studio

The earlier adapter selected ProfileStore.Mock only when `RunService:IsStudio()` was true. If the v2 bootstrap were accidentally enabled in a non-Studio server, ProfileStore would use the real DataStore despite the test-oriented store name.

**Fix applied on the feature branch:** ProfileStore.Mock is now selected by default in every environment. Real DataStore access requires both an explicit `AllowLiveDataStore = true` setting and an exact non-production `LiveDataStorePlaceId` match. The adapter also refuses the production PlaceId and requires a store name containing `TEST`.

**Regression coverage added:** source-contract checks verify the deny-by-default configuration and explicit place/store guards. Roblox runtime tests are still required to validate the behavior in Studio and an isolated test place.

## Current findings and release gates

### High: ABYSS integration has not been runtime-tested

Files: `src/server/DataService.lua`, `src/server/Main.server.lua`, `vendor/ProfileStore.luau`

The adapter now delegates core profile-session behavior to ProfileStore instead of maintaining a custom lock algorithm. This is a more established boundary, but does not prove ABYSS's adapter works correctly under actual Roblox scheduling, MessagingService, DataStore throttling, rapid rejoin, or server shutdown.

**Required before launch:** test in a separate unpublished test place with `UseMockDataStoreInStudio = false`, run two-server contention and rejoin tests, force shutdown, and observe ProfileStore error/session-end signals. Keep Studio mock mode enabled for ordinary tests.

### Medium: schema migration coverage is intentionally narrow

File: `src/server/DataService.lua`

Schema 0 and unversioned profiles can be normalized into the current shape. Unsupported intermediate and future versions fail closed. There is no generalized migration registry.

**Required before a data-shape change:** add a version-by-version migration path and test fixtures for every prior schema.

### Medium: tagged model construction order remains a contract

File: `src/server/CaptureService.lua`

A model must have its catalog CreatureId and BasePart before the `ABYSS_CaptureCreature` tag is added. Invalid models are warned and skipped; later attribute/part changes are not automatically rebound.

**Required before production spawning:** make the spawn manager construct, position, configure, then tag models, and test tag removal/re-addition.

### Medium: spawn manager needs runtime verification with real models

File: `src/server/CreatureSpawnService.lua`

The code now clones catalog templates from `ServerStorage/ABYSS_V2/Creatures`, selects by zone and configured SpawnWeight, and registers one active model per tagged spawn point. Successful captures consume the current model and its spawn point schedules a fresh instance.

**Required before economy launch:** build actual creature models, add correctly placed spawn points, then test weighted selection, missing templates, tag removal, simultaneous captures, despawns, respawn timing, and server shutdown in Studio.

### Low: temporary HUD is not the final simulator UI

File: `src/client/Main.client.lua`

It is viewport-scaled and protects against stale toast timers, but it does not implement the approved left-side navigation rail or the required responsive panels. It remains a functional placeholder.

## Verification record

- Python source-contract CI: an earlier custom-lock revision passed; the first CI run after the ProfileStore refactor failed on one stale test assertion. The assertion was corrected; the latest commit's run is not yet visible.
- StyLua parse/format verification: passed on the earlier custom-lock revision; a latest-revision pass is not yet confirmed.
- Luau strict type analysis: not run.
- Roblox Studio Play test: not run.
- DataStore test place / multi-server tests: not run.
- Gemini independent review: not completed. The workflow skips the review step because the repository secret is absent.

## Decision

Keep PR #2 in draft. Do not merge this slice into main, install it in the production place, use production player data, or launch it until current CI is green, independent review findings are reconciled, and the Roblox Studio/DataStore acceptance tests pass.
