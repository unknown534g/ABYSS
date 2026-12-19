# ABYSS - Task Board

This is the shared implementation queue. Update status and evidence as work is completed.

Status labels:
- `[ ]` Not started or not verified.
- `[~]` In progress.
- `[x]` Implemented and tested.
- `[?]` Blocked or requires verification.

## Priority 0: establish a safe working baseline

- [x] Connect to the correct ABYSS place in Roblox Studio and confirm live place ID `133167205383260` (read-only inspection, 2026-12-20).
- [x] Confirm Roblox Studio MCP can inspect the live place (read-only inspection succeeded; no test write was performed).
- [x] Resolve the previously reported black viewport/tool-availability issue. The user confirmed the viewport is now working normally on 2026-12-20. Claude's earlier captures had been black, so this is user-confirmed rather than independently re-tested in the latest inspection.
- [x] Inspect the top-level Workspace hierarchy and compare it with `PROJECT_STATE.md` (2026-12-20).
- [x] Confirm the lobby and lighting backups are present (2026-12-20). Preserve them; do not restore or modify them.
- [x] Inspect `ServerStorage.Templates`: empty (0 children and 0 descendants); no contents to preserve or migrate.
- [x] Inspect `ServerScriptService.Services`: empty (0 children).
- [x] Inspect `ServerScriptService.Main`: enabled Script; currently only requires `ReplicatedStorage.Shared.Config` and prints the configured game name and version.
- [ ] Inspect the contents of `StarterPlayerScripts.Main`, `ReplicatedStorage.Shared.Config`, `ReplicatedStorage.Remotes`, and `StarterGui.MainHUD`.
- [ ] Assign one active Studio-writing agent. Do not let multiple assistants edit Studio simultaneously.

## Priority 1: build a polished visual slice

- [ ] Review the existing Shallows prototype visually in Studio.
- [ ] Plan and approve replacement assets for the 32 temporary `BLOCKOUT_Kelp` parts.
- [ ] Replace temporary blockout kelp with optimized stylized meshes after approval of the asset workflow.
- [ ] Improve the Shallows layout, navigation, silhouettes, landmarks, and color composition.
- [ ] Create a polished cartoon-low-poly lobby prototype with readable portals and shop identities.
- [ ] Check lighting, water readability, visual effects, and performance.
- [ ] Playtest the environment at normal camera distances and on a mobile-sized screen.

## Priority 2: make the first complete gameplay loop

- [ ] Define one starter creature and its capture interaction.
- [ ] Implement the first server-validated capture flow.
- [ ] Implement player inventory and collection-book entry.
- [ ] Implement a simple reward currency.
- [ ] Implement returning to the lobby and spending rewards on one upgrade.
- [ ] Add basic tutorial prompts and clear interaction feedback.
- [ ] Test the loop with more than one player.

**Milestone:** a new player can enter the Shallows, explore, capture a creature, return, see the collection update, and buy an upgrade.

**Next development focus:** start with the smallest server-side starter-creature/capture foundation after inspecting the remaining client, config, remote, and HUD contents. Keep the scope to the first playable loop; do not build a large unused framework.

## Priority 3: reusable gameplay foundations

- [ ] Create data-driven definitions for zones, creatures, rarities, skills, equipment, and rewards.
- [ ] Build shared remote-event handling with validation and rate limits.
- [ ] Implement server-authoritative inventory and economy services.
- [ ] Implement zone unlocks and dive constraints.
- [ ] Implement skill cooldowns and server-side effect validation.
- [ ] Implement safe persistence, autosave, retry behavior, and session-conflict handling.
- [ ] Test reconnects, failed saves, and duplicate requests.

## Priority 4: content expansion

- [ ] Add Coral Gardens with unique geometry, landmarks, and creatures.
- [ ] Add Kelp Forest with search routes and sonar use.
- [ ] Add Sunken Ruins with exploration puzzles and treasure.
- [ ] Add The Deep with more challenging encounters.
- [ ] Add Abyssal Trench as the advanced endgame region.
- [ ] Build and optimize creature models, animations, and behaviors.
- [ ] Expand collection variants and rarity progression after the basic loop is balanced.

## Priority 5: progression, UI, and social features

- [ ] Build inventory, collection, skill, equipment, zone, quest, and shop panels.
- [ ] Add daily quests and rewards.
- [ ] Add equipment upgrades and skill unlock progression.
- [ ] Add trading with atomic server-side validation and confirmation.
- [ ] Add social features and creature display options.
- [ ] Ensure all essential screens and controls work on touch devices.

## Priority 6: polish and release readiness

- [ ] Add verified, properly licensed ambience and zone music.
- [ ] Polish particles, bubbles, light rays, and underwater visual effects.
- [ ] Optimize meshes, textures, scripts, streaming, and memory use.
- [ ] Test multiplayer edge cases and exploit-resistant server validation.
- [ ] Test on desktop and mobile devices.
- [ ] Fix Output errors and known gameplay bugs.
- [ ] Review monetization only after the free progression loop is fun and complete.
- [ ] Obtain explicit owner approval before creating paid products or publishing.

## Handoff rule

After each task, report the exact changes and test evidence. Update `PROJECT_STATE.md` and this file. Never mark a task `[x]` just because code was written or a plan was discussed.
