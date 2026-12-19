# ABYSS v2 first-slice review notes

Reviewer: ChatGPT source review
Date: 2026-12-20
Scope: static source inspection only. No Roblox Studio runtime, Luau CLI, or external Gemini execution was available.

## Changes made during review

- Added finite-number and range validation for stored coin balances, upgrade levels, capture timestamps, and capture rewards.
- Rejects unknown creature IDs while sanitizing saved collection records.
- Added per-creature capture lock and lock cleanup when models are destroyed.
- Added per-player capture cooldown cleanup on PlayerRemoving.
- Added explicit critical logging if the final PlayerRemoving save fails.
- Kept the isolated test DataStore name.

## Findings

### Critical: no cross-server session locking

Files: `src/server/DataService.lua`

The current Load path uses GetAsync and Save uses UpdateAsync that unconditionally returns this server's snapshot. If the same user has overlapping server sessions, one server can overwrite newer data from another. This can cause lost progress and item/coin rollback or duplication scenarios. The Roblox Creator documentation describes session locking as necessary for this exact class of race.

**Required before launch:** implement a reviewed session-locking system using atomic UpdateAsync lock acquisition, lease refresh/expiry, ownership verification on every save, and lock release on final save. Prefer a mature, maintained profile/session library over an improvised lock. Test rapid rejoin, teleport, server crash, and expired-lock recovery.

### High: failed final save still releases in-memory profile

Files: `src/server/Main.server.lua`, `src/server/DataService.lua`

PlayerRemoving logs a critical error if Save fails, but then releases the profile. Once released, this server cannot retry from its in-memory copy. This is a known prototype limitation, but should be handled deliberately before launch with a robust session/profile library and clear failure strategy.

### Medium: schema migration is not implemented

Files: `src/server/DataService.lua`

The sanitizer always rewrites SchemaVersion to the current version. It does not branch on older versions or migrate fields. Before changing the stored shape, add explicit versioned migrations and tests with representative old records.

### Medium: tagged creature setup order matters

Files: `src/server/CaptureService.lua`

A tagged model missing CreatureId or a BasePart is skipped. If attributes/parts are added after the tag event, the current service does not retry binding automatically. Studio integration must create the model, set attributes and parts, then apply the tag; a production spawn manager should bind only after construction is complete.

### Medium: remote name/type collisions are not robustly handled

Files: `src/server/Main.server.lua`

ensureRemote creates a new RemoteEvent if a same-named child exists with the wrong class, leaving a duplicate name. The isolated ABYSS_V2 folder should be clean, but the bootstrap should instead fail loudly or explicitly replace only its own known conflicting instance.

### Low: temporary HUD has presentation limitations

Files: `src/client/Main.client.lua`

The HUD uses fixed pixel dimensions and does not adapt to small screens, safe areas, or different aspect ratios. Multiple toast timers can also hide a newer message early. This is acceptable for a placeholder, not final mobile UI.

### Low: unused configuration values

Files: `src/shared/Config.lua`

DefaultCatchChance and CoinsPerCapture are not consumed; individual catalog entries currently define their own catch chance and coin reward. Remove the unused settings or make their fallback behavior explicit.

## Verification status

- Static source review: completed.
- Luau typecheck/analyzer: not run.
- Roblox Studio Play test: not run.
- DataStore test in separate test place: not run.
- Multiplayer test: not run.

## Decision

Keep this pull request in draft. Do not merge to main, use production player data, or launch this persistence implementation until the critical session-locking and final-save lifecycle issues are addressed and Studio tests pass.
