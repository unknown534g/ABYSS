# ABYSS - Task Board

Status labels: [ ] not started or unverified; [~] in progress or not fully tested; [x] implemented and tested for the stated scope; [?] blocked or requires verification.

## Priority 0: establish a safe working baseline

- [x] Confirm the correct ABYSS place in Studio: place ID 133167205383260 (2026-12-20).
- [x] Confirm Roblox Studio MCP can inspect the live place.
- [x] Viewport issue: user confirmed it was working normally on 2026-12-20. Claude's earlier captures had been black, so this is user-confirmed rather than independently re-tested.
- [x] Inspect Workspace hierarchy and compare it with PROJECT_STATE.md.
- [x] Confirm lobby and lighting backups are present. Preserve them.
- [x] Inspect ServerStorage.Templates: empty, 0 children and 0 descendants.
- [x] Inspect ServerScriptService.Services: empty before gameplay implementation.
- [x] Inspect initial ServerScriptService.Main bootstrap stub.
- [x] Inspect StarterPlayerScripts.Main, ReplicatedStorage.Shared.Config, ReplicatedStorage.Remotes, and StarterGui.MainHUD before implementation.
- [x] Inspect remaining client/config/remote/HUD contents before gameplay implementation.
- [ ] Assign one active Studio-writing agent. Do not let multiple assistants edit Studio simultaneously.

## Priority 1: build a polished visual slice

- [ ] Review the existing Shallows prototype visually in Studio.
- [ ] Plan and approve replacement assets for the 32 temporary BLOCKOUT_Kelp parts.
- [ ] Replace temporary blockout kelp with optimized stylized meshes after approval of the asset workflow.
- [ ] Improve Shallows layout, navigation, silhouettes, landmarks, and color composition.
- [ ] Create a polished cartoon-low-poly lobby prototype with readable portals and shop identities.
- [ ] Check lighting, water readability, visual effects, and performance.
- [ ] Playtest the environment at normal camera distances and on a mobile-sized screen.

## Priority 2: make the first complete gameplay loop

- [x] Define one starter creature: sunny_guppy / Sunny Guppy, Common, Shallows, configured with a 60% catch chance.
- [~] Implement server-side capture interaction and reward path. Code reportedly checks proximity, cooldown, caught state, and catch roll; a real successful capture has not yet been triggered and verified.
- [~] Implement player inventory and reward currency. In-memory Inventory service and coin validation are present, but live capture-to-inventory reward is unverified. Data is not persistent.
- [~] Implement inventory snapshot request. RequestInventory RemoteEvent, client listener-before-request ordering, server read-only response, and 0.5-second per-player throttle are implemented; an unmistakable snapshot round-trip is not yet verified.
- [ ] Implement collection-book UI and visible creature ownership.
- [ ] Implement returning to the lobby and spending rewards on one upgrade.
- [~] Add basic interaction feedback. ProximityPrompts and a client toast are implemented, but the success toast has not been verified through a real capture.
- [ ] Test the complete loop with more than one player.
- [ ] Verify a real capture from prompt trigger through creature grant, +25 coin reward, client update/toast, and 45-second respawn.
- [ ] Verify RequestInventory returns the existing snapshot to the client and rapid repeated requests do not change inventory or grant rewards.
- [ ] Verify server inventory state for an actual joined player during Play mode.
- [ ] Add a stylized creature model after the mesh/asset workflow is reviewed and approved.
- [ ] Save the reviewed implementation to the Roblox place after confirming the current Studio changes are correct. Do not publish.

Current milestone status: partially implemented, not complete. A new player cannot yet be confirmed to complete the full explore, capture, return, collection, and upgrade loop.

## Priority 3: reusable gameplay foundations

- [ ] Create data-driven definitions for all zones, creatures, rarities, skills, equipment, and rewards.
- [~] Build shared remote-event handling with validation and rate limits. Current capture remotes are server-to-client notifications only; general request validation and rate limiting remain needed as client requests are added.
- [~] Implement server-authoritative inventory and economy services. Current Inventory is in-memory only; persistence and broader economy functionality remain outstanding.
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

- [~] Add initial HUD coin label and capture-toast label. Their real capture update path still needs an end-to-end test.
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

## Latest implementation report (2026-12-20)

Claude reported:
- Config version bumped to 0.1.1 with CaptureRange 14, CaptureCooldown 2 seconds, RespawnTime 45 seconds, and CoinsPerCapture 25.
- Added Shared.Creatures with Sunny Guppy.
- Added CaptureResult and InventoryUpdated RemoteEvents (server-to-client).
- Added Services.Inventory and Services.CaptureService.
- Updated server and client Main scripts.
- Added CoinLabel and ToastLabel under MainHUD.
- Created three runtime capture spawns in Workspace.CaptureSpawns during Play mode, each with a ProximityPrompt.
- Fifteen offline unit checks reportedly passed.
- A Play session verified spawn prompts, spawn height, remotes, PlayerGui HUD, and server startup.
- The actual ProximityPrompt capture was not triggered; success, reward, respawn, and toast remain unverified.
- A prior server test-harness read did not find an inventory for the joined player. Claude suspects the harness loaded a separate Lua module state; this explanation is plausible but not proven.
- Only a single-player test session was used.
- Claude reported that it did not save or publish the place. Confirm the current Studio changes are still present and save after review; do not publish.
- Latest pass added RequestInventory (client-to-server) with a 0.5-second per-player accepted-request interval; server only returns existing inventory. Client connects the InventoryUpdated listener before firing the request. Play startup had no console errors and a five-request burst caused no errors, but the reply and throttle behavior are not yet observably proven.

## Handoff rule

After each task, report exact changes and test evidence. Update PROJECT_STATE.md and this file. Never mark a task [x] merely because code was written or a plan was discussed.
