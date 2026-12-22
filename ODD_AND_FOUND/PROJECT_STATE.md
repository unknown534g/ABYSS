# Project State — The Clue Bureau

Last updated: 22 December 2026.

## Source of truth
- Repository: unknown534g/The-Clue-Bureau
- Active branch: game/odd-and-found
- The active project specification is this ODD_AND_FOUND folder.
- Current continuity instructions: NEXT_SESSION_HANDOFF.md.
- Long-term business direction: EXPANSION_BLUEPRINT.md.
- Case 2 design: CASE_002_DESIGN.md.
- New artwork instructions: ASSET_PRODUCTION_PIPELINE.md.

## Important status distinction
The following Studio implementation details were reported by the owner's latest Claude session. They have not been independently audited from the place in this repository. Do not treat them as verified source code until the next session inspects the actual open Studio place.

## Latest owner-relayed Studio status
- Working place: D:\\ClueBureau.rbxl.
- Latest reported saved place version: version 10, saved to Roblox but not published.
- The illustrated character on the home desk was repositioned and resized; the wide-screen background composition was adjusted.
- The case system was reported as modular, with case modules under ServerStorage.Content.Cases.
- Chapters, case unlocks, coins, XP, coworker selection, cosmetics and a daily bonus were reported as present.
- A versioned profile/save system was reported as present.
- Shop is reported as switched off.
- Existing project scripts were backed up in ServerStorage.Backup_pre_expandable_20261222.
- Approximately 66 supplied UI assets were reported as already uploaded and recorded in an asset manifest. Verify the manifest and IDs in Studio. Do not re-import these assets or create duplicates.

## Persistence — not yet verified
- The latest report explicitly said real DataStore persistence was not confirmed because Studio API access was disabled.
- A stand-in save-store test passed, but that is not proof of real persistence.
- The owner was asked to enable Game Settings > Security > Allow Studio Access to API Services. Whether it is now enabled is unknown.
- The next Claude session must check this setting and run a real save/load test using a test-only DataStore/keyspace. Never test against production player data.
- A failed profile read must never overwrite valid saved data with defaults. Reward claims must be server-authoritative and idempotent.

## GitHub source sync gap
At the branch snapshot inspected on 22 December 2026, the ODD_AND_FOUND folder contained design documents and the two UI asset ZIPs, but no current Clue Bureau Luau source tree. Historical files under root implementation/v2 are unrelated and must not be copied or used.

The latest Studio changes may exist only inside the saved Roblox place. The next session must inspect Studio and export/mirror the verified current source into a dedicated ODD_AND_FOUND source folder before treating GitHub as a complete code backup.

## Verified repository additions in this preparation
- EXPANSION_BLUEPRINT.md: agency business progression, daily/weekly returns and update roadmap.
- CASE_002_DESIGN.md: complete authored design for The Missing Masterpiece.
- ASSET_PRODUCTION_PIPELINE.md: 2D illustrated art rules, Case 2 asset list, naming and Gemini prompts.
- NEXT_SESSION_HANDOFF.md: exact resume steps and known repository/Studio mismatch.
- UI_VISUAL_DESIGN.md, DEVELOPMENT_PROMPTS.md and CLAUDE_START_PROMPT.md were aligned with the approved 2D illustrated character direction.
- CLAUDE_TASK.md now points the next session to the handoff and expansion documents.

## Exact next steps
1. Open and verify D:\\ClueBureau.rbxl. Never open or change D:\\QuipClub.rbxl.
2. Inspect the current Studio hierarchy, case catalog, profile service, remote validation, asset manifest and backups.
3. Verify real DataStore save/load in a test environment, including completed cases, rewards, staff, cosmetics and daily claim state.
4. Sync the verified current Luau source into the active GitHub branch without replacing working scripts or copying historical project files.
5. Only after the persistence gate passes, begin Case 2 using CASE_002_DESIGN.md.
6. Generate and review original 2D illustrated art using ASSET_PRODUCTION_PIPELINE.md. Keep the existing 66 uploaded assets and IDs.
7. Verify the current daily bonus before adding or duplicating daily systems.
8. Update this file and NEXT_SESSION_HANDOFF.md with exact test results before any usage stop.

## Do not do
- Do not rebuild the game from scratch.
- Do not re-import the existing 66 assets.
- Do not assume Studio code is already synchronized to GitHub.
- Do not claim real DataStore persistence until a real leave/rejoin test passes.
- Do not publish, spend Robux, configure live products or invent Marketplace IDs.
- Do not use Roblox avatars or 3D human characters; use drawn 2D illustration.
- Do not modify QuipClub, ABYSS or historical project files.
