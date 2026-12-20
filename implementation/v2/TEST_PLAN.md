# ABYSS v2 first-slice test plan

Do not mark any test complete until it has been run in Roblox Studio Play mode and the result observed.

## Integration setup

1. Create the folder hierarchy described in `README.md`.
2. Add Config + CreatureCatalog under `ReplicatedStorage/ABYSS_V2/Shared`.
3. Add the pinned ProfileStore ModuleScript under `ServerScriptService/ABYSS_V2/Vendor`.
4. Add DataService + CaptureService under `ServerScriptService/ABYSS_V2/Services`.
5. Add Main.server.lua and the client LocalScript at the paths in README.
6. Tag at least one test creature Model with `ABYSS_CaptureCreature`.
7. Set its `CreatureId` attribute to `sunny_guppy`.
8. Ensure it contains a BasePart and place it on a walkable Shallows path.
9. Keep `Persistence.AllowLiveDataStore = false` for all ordinary Studio and game tests. ProfileStore.Mock is the default in every environment.

## Functional tests

- [ ] New player loads a default profile and sees Coins: 0, Creatures: 0.
- [ ] Snapshot request returns server-owned data.
- [ ] A valid tagged spawn point creates exactly one creature from the matching zone pool.
- [ ] A spawn point cannot own more than one active creature.
- [ ] A successful capture consumes the model and respawns a fresh model after the configured delay.
- [ ] Removing a spawn-point tag removes its creature and cancels pending respawn.
- [ ] Missing templates, invalid zones, and invalid template models fail closed without a malformed spawn.
- [ ] In-range capture success grants exactly one creature and the configured coins.
- [ ] Failed capture grants no creature and no coins.
- [ ] Repeated prompt spam is rate-limited.
- [ ] A player outside the allowed distance cannot receive a capture reward.
- [ ] An invalid or missing CreatureId cannot be captured.
- [ ] Full collection rejects further captures without granting currency.
- [ ] Capture feedback updates the HUD.
- [ ] Capturing one creature does not reactivate that same model; the spawn manager creates a fresh instance.
- [ ] Player leave ends the profile session; rejoin restores the same coin and creature counts when using the persistence test place.
- [ ] Simultaneous two-player captures do not share or overwrite player data.
- [ ] Mobile prompt and HUD remain readable.
- [ ] External profile-session termination clears server state and causes the affected player to rejoin.

## Persistence tests

Ordinary Studio tests should use ProfileStore.Mock. This mock is in-memory and is not expected to persist after a server session ends.

For actual persistence tests only:
- Use a separate, unpublished test place.
- Record its exact PlaceId.
- Set `Persistence.AllowLiveDataStore = true` and `Persistence.LiveDataStorePlaceId` to that exact PlaceId in the test copy.
- The adapter must refuse live access if the PlaceId differs, if it equals the production PlaceId (`133167205383260`), or if the store name does not contain `TEST`.
- Enable API access for that test place only.
- Keep the data store name `ABYSS_V2_PROFILESTORE_TEST_PlayerData`.
- Never enable real DataStore access in the production place or use production player data.
- Restore `AllowLiveDataStore = false` after the test work.

Then run:
- [ ] Load, change coins/collection, leave normally, and rejoin to verify saved values.
- [ ] Start two servers with the same test account; confirm the second session waits for the current session to end rather than loading stale data.
- [ ] Rapidly rejoin while the first server is ending the profile session.
- [ ] Force-close a test server and verify ProfileStore recovers the session according to its configured conflict/assume-dead policy.
- [ ] Simulate DataStore throttling/errors and confirm ProfileStore logs the errors and retains its retry/session behavior.
- [ ] Verify server shutdown releases active sessions and completes profile saves.
- [ ] Test malformed data, duplicate UIDs, unknown creature IDs, NaN/infinite balances, and future schema versions.
- [ ] Confirm ProfileStore.OnError, OnOverwrite, and OnCriticalToggle diagnostics are visible when appropriate.

## Security / resilience tests

- [ ] Client cannot grant coins or creatures because no grant remote exists.
- [ ] All rewards are selected from server-side CreatureCatalog.
- [ ] Server validates character root, alive Humanoid, tag, line of sight, and distance before granting.
- [ ] Profile load failure fails closed rather than silently starting a blank profile.
- [ ] Live DataStore access remains disabled in every environment unless the exact non-production test PlaceId is explicitly allowlisted.
- [ ] Enabling live DataStore access with a missing, mismatched, or production PlaceId fails closed before any player profile load.
- [ ] Session end clears profile state and blocks any further reward grant.
- [ ] Test malformed stored data and unknown creature records.
- [ ] Test server shutdown with active players.

## Known prototype limitations

- ProfileStore is pinned at the commit in `vendor/README.md`. The library provides session management, locking, retries, autosaving, and shutdown behavior, but the ABYSS integration adapter has not yet been runtime-tested in this place.
- Schema 0 / unversioned profiles can be normalized into the current shape. There is no general migration framework for future schema changes; unsupported intermediate and future versions fail closed.
- The capture prompt is a temporary interaction, not final custom UI.
- The server-owned spawn manager creates one creature per tagged spawn point from ServerStorage templates, selects from the zone pool using SpawnWeight, consumes caught creatures, and schedules a fresh instance. It still needs Studio Play-mode tests with actual templates and world spawn-point Parts.
- The functional HUD is temporary and does not replace the required left-side simulator navigation.
- Upgrades, trading, gamepasses, hoverboard movement, and full collection UI are not included in this first slice.
