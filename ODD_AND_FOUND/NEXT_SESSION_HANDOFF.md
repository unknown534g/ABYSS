# The Clue Bureau — Next Claude Session Handoff

Updated: 22 December 2026  
Active repository: unknown534g/The-Clue-Bureau  
Active branch: game/odd-and-found

## Read this first

1. Root AGENTS.md.
2. ODD_AND_FOUND/CLAUDE_TASK.md.
3. This file.
4. ODD_AND_FOUND/PROJECT_STATE.md.
5. ODD_AND_FOUND/EXPANSION_BLUEPRINT.md.
6. ODD_AND_FOUND/CASE_002_DESIGN.md and ODD_AND_FOUND/ASSET_PRODUCTION_PIPELINE.md when the save gate is complete.

Do not read unrelated root history or modify other branches. In particular, do not touch QuipClub, D:\\QuipClub.rbxl, implementation/v2, or any unrelated Studio place or asset.

## Important repository-versus-Studio mismatch

The current GitHub branch was inspected on 22 December 2026. Its latest branch commit at inspection was 34549e917b11421e9b10cdb0e6ed2c6263fc1028, message "Add files via upload", dated 18:24:27 UTC.

The repository tree at that commit contains the project specifications and UI asset ZIPs, but no current Clue Bureau Luau source tree under ODD_AND_FOUND. The Luau files visible elsewhere in the repository are under the historical root implementation/v2 folder and must not be copied or treated as this game's source.

The latest Claude session's Studio work was reported by the owner from Claude's response, but it was not independently verified from GitHub:
- Local Studio place: D:\\ClueBureau.rbxl.
- Latest reported saved place version: version 10, saved but not published.
- The desk character positioning and wide-screen background composition were adjusted.
- Case definitions were moved into separate modules under ServerStorage.Content.Cases.
- A chapter/case progression foundation, coins, XP, daily bonus, coworker and cosmetic systems were reported.
- A versioned profile/save system was reported.
- The shop is switched off.
- The 66 supplied UI assets were reported as already uploaded and recorded.
- The previous scripts were backed up in ServerStorage.Backup_pre_expandable_20261222.

These are owner-relayed session notes, not an independent code audit. Inspect the actual open Studio place and its hierarchy before making changes. Do not assume GitHub contains the latest Studio code.

## Persistence status — blocking verification

The previous session explicitly said real DataStore persistence was NOT confirmed because Studio API access was turned off. It only passed a stand-in save-store test. The owner was instructed to enable Game Settings > Security > Allow Studio Access to API Services, but the final enabled state is not confirmed here.

Next session must:
1. Verify that D:\\ClueBureau.rbxl is the active Studio document. Never open or change D:\\QuipClub.rbxl.
2. Inspect the profile service, DataStore name, schema version, migrations, save and load error handling.
3. Confirm API Services is enabled only for the test experience and use a test-only DataStore/keyspace. Never test against production player data.
4. Run a real save/load test: complete the starter case, receive rewards, stop the test session, start again, and verify coins, XP, completed cases, recruited coworker, cosmetics, settings and daily claim state.
5. Test a new profile and a simulated DataStore failure. A failed read must never overwrite a valid saved profile with defaults.
6. Check duplicate claim/reward calls and verify rewards are idempotent.
7. Record exact output and results. Do not claim persistence works until the real test passes.

If API access is still off, report the exact blocker and continue with repository/source sync work that does not depend on it. Do not disable existing safe behavior.

## Asset status

The branch contains:
- ODD_AND_FOUND/Completed_UI_Assets.zip
- ODD_AND_FOUND/The_Clue_Bureau_UI_Pack.zip

The latest Claude session reported that 66 supplied assets had already been uploaded to Roblox and recorded in an asset manifest. Verify the actual manifest and IDs in Studio. Do not re-import those 66 assets or create duplicates. Verify that each ID loads before relying on it.

The owner-approved visual correction is important: coworker and character artwork must be drawn 2D illustration. No Roblox avatars, R6/R15 rigs, blocky 3D people, photorealistic people or anime. The older sentence in UI_VISUAL_DESIGN.md that says Roblox-style 3D avatar characters is being superseded by this explicit art direction; update the active visual spec to match.

## Exact next development order

### Gate 1 — Verify and protect the current build
- Inspect Studio and identify all current scripts/modules, backups, remotes, asset manifests and case registry.
- Save a new backup without deleting existing backups.
- Run the real DataStore test described above.
- Check the home scene, character alignment and responsive layouts.
- Do not publish.

### Gate 2 — Sync the actual game source into GitHub
- Export or mirror the verified current Clue Bureau Luau source into a dedicated ODD_AND_FOUND source folder.
- Preserve the existing Studio scripts and all asset IDs.
- Ensure default.project.json/Studio mapping matches the actual place before using automated sync.
- Do not copy root implementation/v2 or QuipClub/ABYSS files.
- Commit source and an accurate PROJECT_STATE update to game/odd-and-found.
- Keep secrets, tokens and credentials out of GitHub.

### Gate 3 — Build the first content expansion
- Use CASE_002_DESIGN.md as the source of truth for Case 2.
- Use ASSET_PRODUCTION_PIPELINE.md to create and review art.
- The asset pack is not generated yet. The Gemini prompts are prepared, not executed.
- Integrate the case as a data module using a stable CaseId and version.
- Ensure the UI discovers it from the case catalog without hardcoded screen changes.
- Test all evidence, deductions, wrong-answer hints, final reveal, rewards, replay and persistence.

### Gate 4 — Expand the agency loop
- Verify the already-reported daily bonus before adding anything.
- Implement/finish Daily Bureau Desk tasks and Daily Curio only if the existing build lacks them.
- Make rewards server-authoritative and idempotent.
- Add a small number of useful office upgrades and a clear next agency goal.
- Keep no missed-day penalty, no staff upkeep, no paid clue advantage and no forced waiting.

### Gate 5 — Keep updating safely
- Add case packs, new illustrated locations, coworkers, office departments and district branches through stable registries.
- One new feature or content pack at a time, with tests.
- Update PROJECT_STATE.md at every milestone boundary and before any usage stop.

## Art and Gemini status

A Gemini prompt and asset list now exist in ODD_AND_FOUND/ASSET_PRODUCTION_PIPELINE.md. No Gemini generation has happened from this handoff. A direct connection to the owner's personal Gemini account is not available in this session. Use the supplied prompt in Gemini with the approved Warm Toybox reference and review the outputs before Roblox upload. Never claim that generated images are in the repo or Roblox until their files are actually present.

## Session rules

- Do not rebuild the game from scratch.
- Do not re-upload the existing 66 assets.
- Do not begin Case 2 implementation before the real-save gate passes.
- Do not publish, spend Robux, configure live products or add live Marketplace IDs.
- Avoid long plans and reports. Inspect once, take the next concrete action, save frequently and record exact results.
- If usage is close to ending, update this handoff and PROJECT_STATE.md with completed work, exact current location and the next action.