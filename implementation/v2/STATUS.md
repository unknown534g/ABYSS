# ABYSS v2 implementation status

Updated: 2026-12-20

## Implemented in the source branch

- Isolated v2 source pack for the first capture-and-collection slice.
- 24 data-driven creature definitions across six zones, four per zone, with weighted spawn metadata. Catalog records are frozen. Unique visual concepts and habitat/animation guidance are in `CREATURE_ROSTER.md`.
- Server-owned creature spawn manager: tagged zone-specific spawn points, ServerStorage template validation, weighted catalog selection, one-active-creature-per-point, fresh-instance respawn, and spawn-point/model cleanup.
- Successful capture consumes the creature model instead of re-enabling the same static instance.
- Server-authoritative capture using CollectionService tags, catalog-controlled catch chance/rewards, player cooldown, living-character checks, server distance validation, and line-of-sight raycast.
- Per-creature capture lock and prompt/tag/model lifecycle cleanup.
- Server-owned coins and collection records with snapshot remotes.
- Pinned ProfileStore dependency (upstream commit recorded in `vendor/README.md`, Apache 2.0 license included) for player profile sessions, session locking, autosaving, conflict handling, retries, and shutdown saving.
- ABYSS DataService adapter with profile ownership, schema validation, bounded data sanitization, duplicate UID handling, guarded ProfileStore loading, server-only reward mutation, and session-end handling.
- ProfileStore.Mock is the default in every environment. Real persistence is denied unless `AllowLiveDataStore = true` and the exact non-production test PlaceId is configured; mismatched and production PlaceIds fail closed.
- Temporary responsive functional HUD with stale-toast timer protection.
- Python source-contract tests and GitHub Actions source-check workflow.
- Place-scoped Rojo 7.8.1 project manifest for the first v2 source slice, locked to place ID `133167205383260`; every mapped container preserves unknown Studio instances and both v2 bootstraps remain disabled by default.
- Pinned local tool manifest (`rokit.toml`): Rojo 7.8.1 and StyLua 2.7.0.
- VS Code workspace recommendations/settings for Rojo and Luau LSP 1.71.0.
- Development setup guide with built-in Roblox Studio MCP Quick Connect instructions, Blender MCP separation, backup checks, and safe first-sync steps.
- CI verifies Python contracts, StyLua, Rojo build/sourcemap, and Luau LSP analysis with Roblox definitions.

## Latest automated verification

- Commit tested: `7c427d8d770251f68b502f5a5ae2a688a3def8cc`.
- GitHub Actions run [50643388441](https://github.com/unknown534g/ABYSS/actions/runs/50643388441): **success**.
- Python source-contract tests passed, including new checks for the Rojo target place ID, restricted v2-only mapping, unknown-instance preservation, and disabled bootstrap scripts.
- StyLua 2.7.0 formatting/parse verification passed.
- Rojo 7.8.1 successfully built the isolated source-only place and generated its sourcemap.
- Luau LSP 1.71.0 analysis passed with Roblox platform definitions and the generated Rojo sourcemap; vendored ProfileStore is excluded from first-party diagnostics.
- Gemini Review workflow [50643388076](https://github.com/unknown534g/ABYSS/actions/runs/50643388076) completed, but the actual `Run Gemini code review` step was **skipped**. No independent Gemini review is claimed.
- These are CI/static checks only, not Roblox Studio runtime or persistence tests.

## Not verified

- The Rojo/VS Code toolchain has been prepared in GitHub, but Rokit, Rojo CLI, VS Code extensions, and the Studio Rojo plugin have not yet been installed on the owner's Windows PC.
- No source file has been installed/synced into Roblox Studio by this branch.
- No Roblox Play-mode test, creature spawn/respawn test, multiplayer test, or real DataStore persistence test has been run.
- No independent Gemini review has been completed (the workflow's actual review step is skipped).
- The local ArtKit_v2 project, ten FBX exports, and pending renders still need direct on-disk verification by Claude.
- No final map, approved creature models, finished simulator navigation rail, full collection UI, hoverboard system, upgrades, quests, trading, or Gamepasses have been integrated into Studio. The 24-creature catalog and roster exist in source, but the 24 unique 3D models still need to be created and imported.
- Claude has reportedly created a custom ABYSS join/loading screen. The owner observed a capture during the fade with the old Lobby visible behind it; the early opaque frame and a correct transition into the NEW Hub are not yet verified.

## Not launch-ready

The source checks passing does not mean the Roblox game is integrated or launch-ready. The ProfileStore adapter still needs Studio and separate-test-place verification. The default Studio mock is intentionally non-persistent. Keep the isolated test DataStore name. The functional HUD and ProximityPrompt are placeholders.

## Next gates

1. Have Claude resume from `CURRENT_HANDOFF.md` and `TASKS.md`; first verify the existing ArtKit_v2 files rather than rebuilding them.
2. Finish close-up multi-angle ArtKit_v2 renders and a readable contact sheet; keep v1 intact.
3. Build the new hub and Shallows side-by-side with existing maps, using the accepted cartoon low-poly direction and actual custom assets.
4. Integrate and Play-test the first capture slice in isolated v2 folders.
5. Continue through hoverboards, the left-side simulator UI, the remaining zones, creatures, progression, quests, persistence, multiplayer, and mobile support.
6. Do not upload assets, replace old maps, delete backups, configure paid products, spend Robux, or publish without explicit owner approval.


## Owner directive: the old map is rejected; build an entirely new world

- The owner explicitly said the existing Lobby and current map are NOT the map ABYSS will use.
- They are deprecated legacy reference/rollback only. Do not copy their layout, geometry, composition, or visual style, and do not spend time polishing them.
- Build a completely new Hub/Lobby and all six stages under `Workspace.ABYSS_V2_World` (or a documented equivalent), following `WORLD_REBUILD_SPEC.md`.
- The new Hub is the intended v2 default spawn destination. The loading screen must transition into it.
- The six stages must be complete, distinct playable areas: The Shallows, Coral Gardens, Kelp Forest, Sunken Ruins, The Deep, and Abyssal Trench. Each needs its own layout, landmark, routes, creature habitats, objective point, and return route.
- Build with the approved colorful cartoon low-poly style and custom Blender hero assets; primitive blockouts are not final art.
- Preserve the old map and backups. Do not delete them without explicit approval.

## Latest reported Studio work

- Custom loading screen: reportedly created by Claude, but the captured screenshot was mid-fade and does not prove that the early screen is opaque or that the final destination is the new Hub.
- New replacement Hub: not yet built/verified.
- New Shallows v2: not yet built/verified.
- Coral Gardens, Kelp Forest, Sunken Ruins, The Deep, Abyssal Trench: not yet built/verified.
- Full rebuilt world: not implemented. Do not describe the old Lobby as final.

## Revised next gates

1. Inspect and save the existing loading screen, verify its early frame, and make its destination the new Hub. Do not rebuild it unnecessarily.
2. Verify ArtKit_v2 on disk and reuse valid existing work.
3. Build the new Hub/Lobby from scratch and make it the v2 spawn destination after Play-mode spawn checks.
4. Build the new Shallows and remaining five stages to the quality/acceptance rules in `WORLD_REBUILD_SPEC.md`.
5. Connect portals, stage progression, spawn/return behavior, and hoverboard-friendly routes; test all six stages in Play mode.
6. Only clean up legacy map content or publish after explicit owner approval.


## Additional implementation since the initial v2 slice (2026-12-20)

- Added `src/server/CreatureSpawnService.lua` and mapped it only into the isolated v2 Services folder.
- Added weighted zone spawn metadata for the four starter catalog entries.
- Spawn points use `ABYSS_CreatureSpawnPoint` plus a `Zone` attribute; template Models are held server-side under `ServerStorage/ABYSS_V2/Creatures`.
- Successful capture destroys the spawned instance; the spawn point schedules a fresh weighted selection after its respawn delay.
- Capture feedback now handles a client disconnect without aborting capture cleanup.
- ProfileStore.Mock remains default in all environments; explicit exact non-production test PlaceId allowlisting is required for real persistence.
- Current CI must be checked on the latest branch head before claiming static checks pass. No Studio runtime test has been performed.
