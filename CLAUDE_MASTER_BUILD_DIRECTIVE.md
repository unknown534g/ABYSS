# ABYSS — Claude Master Build Directive

This is the single entry point for the next Claude Desktop session. Read it fully, then follow the current project documents it references. Treat repository files and the live Studio/Blender state as evidence; older reports may be stale.

## OWNER'S LATEST OVERRIDING DIRECTION: THE CURRENT MAP IS REJECTED

The owner has explicitly said the current Lobby and Shallows map are NOT the map ABYSS will use. Do not defend them, polish them into the final design, copy their layouts, or continue adding content to them. They are deprecated prototypes/reference only. Build a completely NEW lobby, complete world map, and all six stages from scratch according to `WORLD_REBUILD_SPEC.md` and `STYLE_GUIDE.md`.

This means a real visual rebuild, not simply renaming folders or adding decorations. The new Hub and six stages must be the intended final game environment. Keep the old map safely preserved as rollback/reference material, but never treat it as the final target. The new loading screen must fade into the NEW Hub. Do not waste the next session redoing the loading screen; verify its saved state and transition briefly, then prioritize world-building.

## Mission

Build ABYSS into the complete, polished Roblox game described in the project specifications. Do not stop at another blockout, lobby-only deliverable, or capture demo. Work autonomously through all safe, reversible work without waiting for approval after each phase. Make sensible decisions, test them, fix failures, save checkpoints, and continue.

The target is a colorful, polished **cartoon low-poly exploration and creature-collection simulator** with six distinct worlds, a beautiful hub, creature capture and collection, hoverboards, progression, a complete left-side simulator UI, and robust multiplayer support.

### Absolute design rules

- Players WALK/RUN on solid ground, paths, terraces, platforms, caves, ruins, and fantasy islands.
- No player swimming mechanics, swimming controls, oxygen meters, realistic underwater physics, or dive timers. Creatures may swim/float as NPCs.
- Hoverboards are a major traversal/progression feature.
- The UI has a vertical navigation rail on the LEFT: Shop, Gamepasses, Hoverboards, Inventory, Collection, Skills, Zones/Worlds, Quests, Settings.
- On first join, show an original premium colorful cartoon ABYSS loading screen with a memorable animated scene, logo, real essential-asset progress, gameplay tips, and a clean transition into the hub. Its quality should evoke the playful polish of leading Roblox simulators such as Pet Simulator 99 without copying its exact artwork, logo, layout, characters, or UI.
- Visual quality must be professional Roblox-game quality: custom silhouettes, thoughtful composition, colorful cohesive palette, landmarks, readable paths, varied elevation, attractive lighting, and meaningful environmental details.
- Do not use primitive cubes/cylinders, repeated asset spam, empty flat terrain, or generic procedural geometry as finished art. Use Blender for custom optimized meshes where appropriate.
- Do not copy another game's exact assets, map, logo, or interface.

## Read these project documents first

Read the current versions from the repository before editing:

- `AGENTS.md`
- `CURRENT_HANDOFF.md`
- `PROJECT_STATE.md`
- `TASKS.md`
- `GAME_DESIGN.md`
- `STYLE_GUIDE.md`
- `HOVERBOARD_SPEC.md`
- `SIMULATOR_UI_SPEC.md`
- `LOADING_SCREEN_SPEC.md`
- `WORLD_REBUILD_SPEC.md`
- `CREATURE_ROSTER.md`
- `MONETIZATION_SPEC.md`
- `DEVELOPMENT_TOOLCHAIN.md`
- `default.project.json`
- `rokit.toml`
- `implementation/v2/README.md`
- `implementation/v2/STATUS.md`
- `implementation/v2/TEST_PLAN.md`
- `implementation/v2/CLAUDE_INTEGRATION_BRIEF.md`

Repository: https://github.com/unknown534g/ABYSS  
Roblox place ID: `133167205383260`  
Current isolated source branch: `feature/v2-vertical-slice`  
Current draft PR: https://github.com/unknown534g/ABYSS/pull/2


## Development toolchain, Studio connection, and safe source sync

Read `DEVELOPMENT_TOOLCHAIN.md` before installing or connecting tools. The repository now contains a place-scoped, v2-only Rojo mapping and pinned tool versions.

### Local tool setup

- From the ABYSS repository root, verify/install the pinned Rokit-managed tools with `rokit install`.
- Verify `rojo --version` is 7.8.1 and `stylua --version` is 2.7.0.
- Install the Rojo Studio plugin with `rojo plugin install` if it is not already present.
- Open the repository root in VS Code and verify the recommended Rojo and Luau LSP extensions.
- Use Luau LSP with the generated Rojo sourcemap and Roblox type definitions. Run the repository tests, StyLua verification, Rojo build, and Luau analysis before integration.

### Roblox Studio MCP

- Prefer Roblox Studio's official built-in MCP server for new connections.
- In Studio, open Assistant, find Manage MCP Servers, enable Studio as an MCP server, and use Studio's Quick Connect for Claude Desktop where available.
- Do not remove or overwrite the existing working local Studio MCP configuration until the built-in connection is confirmed from Claude.
- Confirm that Claude can enumerate the open Studio place and read its PlaceId before making edits.
- Blender MCP remains a separate connection and must also be verified when Blender work is needed.
- Claude remains the only agent allowed to write to the live Studio session.
- If Roblox Studio exposes the Playtest Agent under File → Beta Features, enable it and use it as a separate bounded gameplay tester for repeatable smoke tests. Keep it read/test-only: it must not edit scripts, build the map, alter settings, upload, or publish. See `DEVELOPMENT_TOOLCHAIN.md`. Do not count its output as human acceptance or as proof of persistence/multiplayer/mobile correctness.

### Rojo safeguards

- `default.project.json` is intentionally limited to the first isolated `ABYSS_V2` script hierarchy in the exact place ID above.
- **Every mapped container must keep `"$ignoreUnknownInstances": true`.** In Rojo, `false` means unknown instances may be deleted. Never change these flags to false.
- Do not add Workspace, Terrain, Lighting, StarterGui, the legacy Lobby, or Prototype_Shallows to this source mapping.
- The v2 server and client bootstrap scripts are deliberately `Disabled = true` until their hierarchy and dependencies are inspected.
- Before first sync, save a local backup of the place and verify the Studio PlaceId is exactly `133167205383260`.
- Run `rojo serve default.project.json` from the repository root and connect using the Rojo Studio plugin.
- Inspect Explorer immediately after connecting. Confirm that only the intended v2 scripts/folders are added or updated; the legacy map, scripts, remotes, and backups must remain untouched.
- Stop immediately if the connected place is wrong, a mapped path is unexpected, or any unrelated instance is removed or changed.
- Keep both v2 bootstrap scripts disabled until the source is present, paths are confirmed, and a deliberate isolated Play-mode test is ready.
- A Rojo source-only build is only a validation artifact. It is not a full game place and must never be published.

## Known project facts to verify, not blindly assume

- The existing Lobby and Prototype_Shallows are explicitly rejected and will NOT be used as final content. Preserve them as legacy rollback/reference only. Do not reuse their layout, geometry, composition, or visual design.
- Build the intended new game world under `Workspace.ABYSS_V2_World` (or a documented equivalent), containing a new Hub and all six fully designed stages. The new Hub should become the intended default spawn destination once tested. Keep legacy map folders untouched until the owner approves cleanup.
- Blender MCP previously worked on localhost:9876. Roblox Studio MCP was previously connected to the specified place. Check actual connectivity when the session starts.
- Local ArtKit_v1 exists and must remain unchanged.
- Claude previously reported a separate ArtKit_v2 Blender project, ten FBX exports (nine refined meshes plus the v1 tube coral carried over unchanged), and a pending set of close-up renders/contact sheet. The exact v2 folder path was not recorded. Verify the actual files and do not rebuild valid work.
- The source branch contains a first isolated capture/collection slice and pinned ProfileStore dependency. It is not the whole game and is not yet integrated or runtime-verified in Studio.
- The source checks on commit `d87971c36e30da889c10d40ac3ea2cdb0292c5fd` passed: Python source-contract tests and StyLua verification. GitHub Actions run: https://github.com/unknown534g/ABYSS/actions/runs/50560226965
- The Gemini review workflow completed, but its actual Gemini review step was skipped because `GEMINI_API_KEY` was absent. Do not describe this as a Gemini review.
- No Studio Play test, multi-player test, Luau strict type analysis, or real DataStore persistence test has been established by those CI checks.

## Work continuously in this order

### 1. Reconcile and protect the current state

- Check the current git branch and latest commits; do not overwrite newer work.
- Inspect the live Studio hierarchy and current Blender scene.
- Confirm the place ID before editing.
- Confirm the existing lobby, Shallows, scripts, assets, and backups are intact.
- Check whether `ArtKit_v2.blend`, all ten FBX files, and any renders actually exist; record exact paths and file sizes.
- If a tool is disconnected, diagnose/reconnect it where possible. If Claude's own usage limit is active, it cannot be bypassed: save a precise checkpoint and resume from it when available.

### 2. Finish the art foundation and build the entirely new final world

- Resume the existing ArtKit_v2 files. Do not rebuild v1 or overwrite v2.
- Finish clear front, side, and three-quarter close-up renders for each asset plus a readable full-kit contact sheet. Report triangle counts and palette hex values.
- Improve weak or obviously procedural shapes rather than accepting them as final.
- Read and execute `WORLD_REBUILD_SPEC.md` as the detailed mandatory world brief.
- Build a completely new Hub/Lobby from scratch. It must include the main spawn plaza, a memorable central landmark, six distinct gates, shops/services, quest/tutorial space, Creature Gallery, and a hoverboard station/test route. Do not reuse the existing Lobby's layout or geometry.
- Build ALL six stages: The Shallows, Coral Gardens, Kelp Forest, Sunken Ruins, The Deep, and Abyssal Trench. Each must be a substantial playable zone with its own macro silhouette, path network, elevation, landmark, optional discovery route, creature habitats, quest/objective point, and return/exit.
- Every stage must be a real environment, not an empty square, short corridor, colored terrain patch, or decorative blockout. All six must reach the same visual quality bar.
- Use custom Blender assets for visible hero art and signature props. Avoid primitive Part builds as finished visible art. Optimize mesh complexity, collisions, and part counts without making the world look cheap.
- Keep the new world isolated under `Workspace.ABYSS_V2_World` (or a documented equivalent). This is the intended final environment; the legacy Lobby/Prototype_Shallows are not to be used as final content.
- The default spawn and loading-screen destination for v2 must be the new Hub after safe testing, not the rejected old Lobby. Preserve the old world unchanged as rollback/reference.
- Show actual Blender renders and actual in-game Studio screenshots at normal player scale. A Blender-only object is not yet a Roblox-integrated asset.

### 3. Complete the opening experience and integrate gameplay

- Implement the custom join loading screen exactly to `LOADING_SCREEN_SPEC.md` using ReplicatedFirst. It must appear before the world is revealed, use original colorful cartoon ABYSS art, and transition smoothly into the hub.
- Show real preload progress for a deliberately small list of essential loading-screen, starting HUD/menu, and spawn-area assets. Do not fake percentage progress, use RequestQueueSize, or preload the entire Workspace/six worlds.
- Handle asset failures, delayed character/client readiness, timeouts, respawns, desktop/mobile layouts, and fallback content so players cannot get stuck indefinitely or enter before the essential game state is ready.


- Inspect the current v2 source slice and integrate it only into isolated v2 folders, following `CLAUDE_INTEGRATION_BRIEF.md`.
- Do not sync the whole repository into Studio. Copy only the needed source files and pinned dependency.
- Keep ProfileStore Mock enabled for ordinary Studio runs. Do not use production player data for tests.
- Replace the temporary same-model prompt reset with a server-owned creature spawn/population system.
- Verify the full capture-to-reward-to-collection flow in Play mode before expanding it.
- Build at least 24 distinctive creatures, approximately four per world, with unique visual identities, names, rarity, catch difficulty, rewards, spawn configuration, collection records, and appropriate NPC behavior.
- Implement the collection book, inventory, coins, reliable saving, equipment, upgrades, zone unlocks, quests, daily rewards, and clear player onboarding.
- Implement Harpoon, Capture Net, Abyss Trap, Sonar, Shockwave, and late-game Abyssal Core as distinct skills/tools.
- Implement hoverboards with mount/dismount, steering, acceleration, braking, boost, board tiers, customization, trails, and safe character respawn behavior.
- Build the complete responsive left-side simulator UI and all requested functional panels. Do not leave navigation buttons as decoration.
- Add trading/social systems only after core state, ownership, and multiplayer validation are reliable.
- Monetization is optional and comes after the core free progression is satisfying. Read `MONETIZATION_SPEC.md` and implement its polished Shop plus contextual offer cards: relevant, visually attractive cards may appear in the player's HUD near the appropriate station/activity, with clear benefits and Robux price, an obvious dismiss button, frequency caps, and an explicit player click before Roblox's purchase dialog opens.
- Initial candidate: a 2× Coins Boost for 15 minutes of active play at a target of 9 Robux, alongside free earnable equivalents. Treat this as a proposed product with placeholder IDs until the owner approves actual Creator Dashboard setup.
- Never invent GamePass/developer product IDs or claim prices are live. Verify ownership and grant purchases server-side. Never make core worlds, core creatures, core skills, or full progression pay-only.

### 4. Engineer defensively

- Keep code modular and use strict Luau types where practical.
- Treat all client data as untrusted. Validate and rate-limit every remote on the server.
- Server-authoritatively calculate captures, rewards, inventory, currency, purchases, and unlocks.
- Guard against duplicate rewards, simultaneous interactions, stale character references, player disconnects, respawns, profile session ending, malformed data, save errors, and remote spam.
- Use the pinned ProfileStore library rather than inventing custom session locks.
- Test data persistence only in a separate unpublished test place with an isolated DataStore name and explicit test configuration. Keep mock mode on in ordinary Studio sessions.
- Optimize for low-end devices and mobile: mesh/part counts, collisions, streaming, lighting, particles, memory, UI scale, touch controls, and load times.
- Use current Roblox documentation if an API is uncertain. Never guess at API behavior.

### 5. Test, inspect, and fix

After each meaningful milestone:
- Run all available source tests and format checks.
- Open Roblox Studio Play mode and verify actual behavior.
- Test normal, failure, edge, respawn, disconnect, and multi-player paths where applicable.
- Inspect Output and fix real errors/warnings.
- Capture evidence: screenshots, log excerpts, test results, and exact files/instances changed.
- Inspect map screenshots at player scale; look for empty areas, repeated forms, poor navigation, primitive geometry, visual clutter, and performance issues. Redesign weak sections before calling them finished.
- Review mobile UI at a narrow viewport and test touch behavior.
- Never mark a feature complete merely because scripts or assets exist.

## Work without unnecessary pauses

- Do not ask the owner to make ordinary design or implementation decisions already covered by these specifications.
- Do not stop after writing a plan; execute the next task.
- Do not stop at the first blocker. Diagnose it, try a safe alternative, and keep moving on independent tasks.
- Do not wait for owner feedback between routine reversible tasks. Continue other safe tasks while a visual review or external approval is pending.
- Maintain a checklist and update `TASKS.md`, `PROJECT_STATE.md`, `CURRENT_HANDOFF.md`, and `implementation/v2/STATUS.md` with verified progress.
- Save Blender files, source files, and Studio changes frequently. Maintain versioned backups and avoid destructive overwrite.
- At every handoff, state the exact current step, exact paths, completed tests, remaining blockers, and the next executable action. Do not repeat completed work when resuming.

## Actions that still require explicit owner approval

Continue all safe local work, reversible Studio development, side-by-side prototypes, and code changes autonomously. Do not:
- Delete old maps, scripts, assets, or backups.
- Replace the current production map or move v2 into the production hierarchy.
- Publish the experience.
- Spend Robux or configure/publish paid products.
- Use production DataStores for tests or change live player data/economy.
- Perform any external asset upload or other irreversible action that the owner has not explicitly approved.

When one of these approval-only actions becomes a dependency, prepare everything possible beforehand and continue unrelated safe work. Do not halt the entire project over it.

## Definition of done

Do not call ABYSS complete until the actual Roblox place contains and Play-tests a polished hub and six distinct walkable zones, at least 24 unique creatures, capture/collection, progression/economy, hoverboards, the full working left-side UI, quests/rewards, reliable persistence, multiplayer behavior, and mobile support, with no known critical bugs.

The final report must separate:
1. Built locally in Blender.
2. Exported locally.
3. Imported into Roblox Studio.
4. Integrated into the live place hierarchy.
5. Verified in Play mode.
6. Not done / blocked / awaiting owner approval.

Never claim perfection or completion without evidence.

## Start now

Read the current documents, inspect the real files and tools, verify the newly created loading screen without rebuilding it, and verify ArtKit_v2 without rebuilding valid existing assets. Then begin the full new Hub and six-stage world rebuild from `WORLD_REBUILD_SPEC.md`. Do not spend the session on another plan or on polishing the rejected old Lobby/map. Build ABYSS rather than describing it.


## Latest source-only work prepared before this session (2026-12-20)

Before writing or rebuilding anything, fetch the latest `feature/v2-vertical-slice` branch and inspect its current head. Do not rely on an older local clone or this document's historic commit references.

The current source additions to verify are:

- `implementation/v2/src/server/CreatureSpawnService.lua`: server-owned zone population, one creature per tagged point, weighted catalog selection, ServerStorage templates, fresh-instance respawn.
- `implementation/v2/src/shared/CreatureCatalog.lua`: 24 catalog entries, four per zone, with Zone, Rarity, CatchChance, Coins, and SpawnWeight.
- `CREATURE_ROSTER.md`: visual silhouettes, habits, habitats, and original design direction for all 24 creatures.
- `implementation/v2/src/shared/Config.lua` / `DataService.lua`: ProfileStore.Mock is the default in all environments. Live DataStore access is denied unless an explicit dedicated non-production test PlaceId is allowlisted; production PlaceId is rejected.
- `tests/test_v2_source_contract.py`: checks the 24-entry catalog, spawn service, place allowlist, and isolated Rojo mapping.
- `RUSHERAI_BACKEND_REVIEW_PACKET.md`: source snapshot for independent review. RusherAI previously returned a high-load message; no external model review has been received yet.

### Immediate execution checklist

1. Confirm the local repository branch is `feature/v2-vertical-slice` and pull the latest remote changes. Preserve any uncommitted local work first; do not overwrite it.
2. Check the latest GitHub Actions source-check conclusion for the exact current HEAD. If it is pending or failing, run the same tests locally and fix actual errors before integration. Do not call it green until the current head is green.
3. Inspect the new DataService persistence guard, 24-creature catalog, CreatureSpawnService, CaptureService consumption/respawn, Main bootstrap, and Rojo mapping. Do not recreate any of these systems if they are already correct.
4. Integrate `CreatureSpawnService` into the exact isolated v2 Services folder if it is missing. Keep both v2 bootstraps disabled until dependencies and the place ID are verified.
5. Produce actual creature templates for the new world. Each Model belongs in `ServerStorage/ABYSS_V2/Creatures`, named exactly by CreatureId. Build them in Blender with unique silhouettes and efficient geometry; no primitive placeholders as final art.
6. Build walkable spawn markers tagged `ABYSS_CreatureSpawnPoint` with exact `Zone` attributes. Test one starter-zone marker and one model first; expand only after Play mode proves fresh-instance respawn works.
7. Verify ArtKit_v2 on disk and reuse it; finish pending renders instead of rebuilding valid work.
8. Build the new Hub and six worlds in `Workspace/ABYSS_V2_World`, using `WORLD_REBUILD_SPEC.md` and the established cartoon low-poly art standard. The legacy Lobby/Prototype_Shallows are rejected and must remain untouched.
9. Keep going through actual world and gameplay implementation. Do not stop after documentation, source sync, or one test creature. Save checkpoints and update handoff.
10. If Studio has the Playtest Agent Beta, use it for bounded smoke tests only; Claude remains the only live Studio writer.

**Do not publish, spend Robux, upload paid products, configure live monetization, delete backups, or use live player DataStores.** Ordinary development remains reversible and isolated.


## Latest owner override — read this first

Before continuing, read `CLAUDE_TASK.md`. It is the single executable entry point for the immediate next session. Read `MODERN_SIMULATOR_VISUAL_SPEC.md` for the current Hub art direction. The owner explicitly rejects the portal-plaza / 2019 simulator-lobby design. Do not build portal pads, portal arches, or a six-portal ring. Older portal instructions in this master directive are superseded for the Hub. Build a connected, polished modern simulator town with custom buildings and physical zone routes, using Pet Simulator 99 only as a broad quality benchmark and never copying its distinctive content.
