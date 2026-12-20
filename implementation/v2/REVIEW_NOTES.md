# ABYSS v2 source review notes

Reviewer: ChatGPT source review
Date: 2026-12-20
Scope: static source inspection plus GitHub CI logs where available. No Roblox Studio runtime, Luau type analyzer, or confirmed Gemini review.

## Changes made during the latest pass

- Added an atomic UpdateAsync lease on profile load.
- Added lease-token ownership checks on every save and atomic save/release.
- Added periodic lease refresh for loaded profiles, including clean profiles.
- Added local stale-lease detection and fail-closed reward handling.
- Added player-instance ownership checks to prevent a second Player instance from using or releasing another instance's profile.
- Added rapid-rejoin/load-in-progress guards and snapshot guards.
- Added bounded final-save retries, profile-closing state, and shutdown saves within a bounded BindToClose window.
- Added validation for finite numeric values, balance/upgrade limits, catalog IDs, timestamps, duplicate UIDs, and schema versions.
- Added capture range, line-of-sight, living-character, tag, per-player cooldown, per-creature lock, and prompt/model cleanup checks.
- Improved the temporary HUD's viewport scaling and toast timer behavior.
- Added Python source-contract tests and a GitHub Actions workflow for source checks.
- Added a Gemini PR review workflow on main. Its execution still needs verification.

## Current findings and release gates

### High: custom session lease has not passed multi-server testing

Files: src/server/DataService.lua, src/server/Main.server.lua

The source now has token-based UpdateAsync acquisition, heartbeat refresh, ownership-checked writes, and final lease release. That reduces stale concurrent writes but does not prove correctness under real Roblox DataStore retries, server clock skew, forced shutdown, rapid teleport/rejoin, or throttling. This is custom session-lock code, not a vetted ProfileStore/ProfileService implementation.

**Required before launch:** run two-server contention tests, forced server crash recovery, rapid rejoin during final save, throttled DataStore requests, and shutdown tests in a separate test place. Prefer a mature maintained profile/session library unless the custom implementation is independently approved after those tests.

### Medium: schema migration coverage is intentionally narrow

File: src/server/DataService.lua

Schema 0 and unversioned legacy records are accepted only in the original field shape. Unsupported intermediate and future versions fail closed. No generalized migration registry exists.

**Required before a data-shape change:** add a version-by-version migration path and test fixtures for every prior schema.

### Medium: tagged model construction order remains a contract

File: src/server/CaptureService.lua

A model must have its catalog CreatureId and BasePart before the ABYSS_CaptureCreature tag is added. Invalid models are warned and skipped; later attribute/part changes are not automatically rebound.

**Required before production spawning:** make the spawn manager construct, position, configure, then tag models, and test tag removal/re-addition.

### Medium: capture success re-enables the same model

File: src/server/CaptureService.lua

The prototype disables the prompt and re-enables it after a delay. This proves an interaction loop but is not a production creature population system and could allow repeat farming from a static test model.

**Required before economy launch:** replace this with a server-owned spawn/population service that despawns captured NPCs, schedules controlled respawns, and validates spawn caps.

### Low: temporary HUD is not the final simulator UI

File: src/client/Main.client.lua

It is viewport-scaled and protects against stale toast timers, but it does not implement the approved left-side navigation rail or the required responsive panels. It remains a functional placeholder.

## Verification record

- Python source-contract CI: first observed run failed on an incorrect test expectation. That expectation has been fixed. A passing rerun is not yet confirmed.
- StyLua Luau parser/format verification: not yet confirmed to complete.
- Luau strict type analysis: not run.
- Roblox Studio Play test: not run.
- DataStore test place / multi-server tests: not run.
- Gemini independent review: workflow configured, no completed review observed yet.

## Decision

Keep PR #2 in draft. Do not merge this persistence implementation into main, install it in the production place, use production player data, or launch it until source CI is green, independent review findings are resolved, and the Roblox Studio/DataStore acceptance tests pass.
