# ABYSS - Task Board

This is the shared implementation queue. Update status and evidence as work is completed.

Status labels:
- `[ ]` Not started or not verified.
- `[~]` In progress.
- `[x]` Implemented and tested.
- `[?]` Blocked or requires verification.

## Priority 0: establish a safe working baseline

- [ ] Connect to the correct ABYSS place in Roblox Studio and confirm the live place ID.
- [ ] Confirm Roblox Studio MCP can inspect the live place and make a harmless test change only when appropriate.
- [ ] Resolve the previously reported black viewport/tool-availability issue.
- [ ] Inspect the current Explorer hierarchy and compare it with `PROJECT_STATE.md`.
- [ ] Confirm the lobby and lighting backups still exist and are intact.
- [ ] Assign one active Studio-writing agent. Do not let multiple assistants edit Studio simultaneously.

## Priority 1: build a polished visual slice

- [ ] Review the existing Shallows prototype in Studio.
- [ ] Replace temporary blockout kelp with optimized stylized meshes.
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
