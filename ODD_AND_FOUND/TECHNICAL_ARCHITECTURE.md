# Technical Architecture

## Platform
Roblox Studio + Luau. UI-first with a fixed, illustrated 2.5D office. Use ScreenGui and layered 2D image assets for the scene, coworker portraits, evidence and cosmetics. All human characters must be drawn 2D illustrations, never Roblox avatars or 3D character models. A small number of ViewportFrames may be used for non-character objects only when useful. No walkable world in MVP.

## Suggested source tree
```
src/
  shared/
    Config.lua
    Types.lua
    Remotes.lua
    CaseCatalog.lua
    StaffCatalog.lua
  server/
    Main.server.lua
    Services/
      ProfileService.lua
      CaseService.lua
      EvidenceService.lua
      DeductionService.lua
      AgencyService.lua
      StaffService.lua
      ProgressionService.lua
      RateLimitService.lua
  client/
    Main.client.lua
    Controllers/
      AppController.lua
      CaseController.lua
      OfficeController.lua
      AgencyController.lua
      StaffController.lua
    Components/
      Button.lua
      DossierCard.lua
      EvidenceCard.lua
      CoworkerCard.lua
    Screens/
      AgencyHome.lua
      CaseBriefing.lua
      Investigation.lua
      EvidenceBoard.lua
      Deduction.lua
      Resolution.lua
      RecruitBoard.lua
      MyAgency.lua
      Casebook.lua
      Settings.lua
assets/
  viewport/
  audio/
tests/
  CASE_001_TEST_PLAN.md
```
This is a guide, not a reason to over-engineer. Build only what the vertical slice needs.

## Server-authoritative state
Server owns case progress, clue discoveries, accepted deductions, rewards, Case Credits, Reputation, hired staff, assignment, familiarity, office unlocks, inventory, ownership/equipped cosmetics and co-op membership. Clients request actions but cannot grant rewards, complete cases, unlock staff, or claim purchase success.

## Data-driven cases
Each case definition includes stable CaseId/schema version, title, summary, tone tags, duration, characters/dialogue nodes, scenes/evidence IDs, observation text, clue relationships, puzzle definitions, answer IDs, solution recap and reward configuration. Validate that every accepted conclusion has a tested evidence path.

## Profile schema
Suggested fields:
- SchemaVersion
- CaseCredits
- AgencyReputation
- CompletedCases
- DiscoveredClues
- HiredStaffIds
- StaffFamiliarity
- OfficeThemeId
- FurnitureOwnedIds
- CosmeticOwnedIds
- EquippedCosmetics
- AgencyCardSelections
- Settings

Use server-side DataStoreService with pcall/error handling, UpdateAsync, safe defaults and explicit migrations. Never overwrite a valid profile with defaults after a temporary read failure. Use a separate test place/test data keyspace; never test Studio API access against production player data. Keep a safe no-persistence fallback during the earliest prototype.

## Remotes and validation
Keep a small remote surface. Validate argument types, lengths, allowed IDs, rate limits, player ownership, session membership and current case phase. Never accept arbitrary asset IDs, serialized code, ModuleScript names or client-provided prices. Use idempotent transitions so duplicate requests cannot grant rewards twice.

## Co-op
Target 2–4 players. Shared case state includes clue discoveries and deduction choices. Case continues if someone leaves. A solo player must never wait for matchmaking. Co-op is a later milestone after solo is complete.

## Test matrix
- One-player complete case, retries, revisiting evidence, rewards.
- Save/reopen and safe defaults.
- Two-player shared clue state, duplicate submissions, simultaneous actions.
- Host departure, player departure and reconnect behavior.
- Invalid IDs, oversized inputs, remote spam and client attempts to grant rewards.
- Desktop and phone layouts.
- Server and client Output logs.


## Co-op and competitive architecture (later milestones)
- Use server-authoritative investigation sessions with a stable CaseVersionId.
- Co-op session state includes member roster, host/ownership transfer, shared clue discoveries, shared board pins/connections, team deduction status, and per-player contribution events.
- Every essential clue is available to every participant. A role may change UI organization only, never access to required evidence.
- Player departure must not wipe shared state. Solo can always run independently.
- Case Race score is computed on the server from the fixed case version, correct deduction, essential clue completion and valid evidence links. Time is a tie-breaker only.
- Use idempotent completion/reward grants and prevent duplicate-replay reward exploits.
- Personal-best storage and optional friends/global leaderboard are separate from core case profile persistence. Add global rankings only after privacy and data-integrity review.
- Do not trust client time, score, completion status, Case Credits or submitted case version.
