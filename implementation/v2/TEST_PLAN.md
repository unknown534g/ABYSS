# ABYSS v2 first-slice test plan

Do not mark any test complete until it has been run in Roblox Studio Play mode and the result observed.

## Integration setup

1. Create the folder hierarchy described in `README.md`.
2. Add the two shared ModuleScripts and the three server scripts/modules.
3. Add the client LocalScript under StarterPlayerScripts.
4. Tag at least one test creature Model with `ABYSS_CaptureCreature`.
5. Set its `CreatureId` attribute to `sunny_guppy`.
6. Ensure it contains a BasePart and place it on a walkable Shallows path.
7. For persistence tests, use a separate test place and enable Studio API access there only.

## Functional tests

- [ ] New player loads a default profile and sees Coins: 0, Creatures: 0.
- [ ] Snapshot request returns server-owned data.
- [ ] In-range capture success grants exactly one creature and the configured coins.
- [ ] Failed capture grants no creature and no coins.
- [ ] Repeated prompt spam is rate-limited.
- [ ] A player outside the allowed distance cannot receive a capture reward.
- [ ] An invalid or missing CreatureId cannot be captured.
- [ ] Full collection rejects further captures without granting currency.
- [ ] Capture feedback updates the HUD.
- [ ] A captured prompt disables and becomes available again after the configured delay.
- [ ] Player leave saves; rejoin restores the same coin and creature counts.
- [ ] Simultaneous two-player captures do not share or overwrite player data.
- [ ] Mobile prompt and HUD remain readable.

## Security / resilience tests

- [ ] Client cannot grant coins or creatures because no grant remote exists.
- [ ] All rewards are selected from server-side CreatureCatalog.
- [ ] Server validates character root and distance before granting.
- [ ] DataStore load failure fails closed rather than silently starting a blank profile.
- [ ] DataStore save failures are logged and retried.
- [ ] Test malformed stored data and unknown creature records.
- [ ] Test server shutdown with active players.

## Persistence-specific tests

- [ ] Start two servers with the same test account; confirm the second server cannot acquire an active session.
- [ ] Leave normally; confirm the lock is atomically released with the latest snapshot.
- [ ] Force-close a test server; confirm a new server cannot take over before lease expiry, then can recover after expiry.
- [ ] Simulate DataStore throttling/errors across autosave and final release; confirm no stale server continues awarding progress.
- [ ] Rejoin rapidly while PlayerRemoving/final save is in progress; confirm the old Player instance cannot release or overwrite the new session.
- [ ] Load malformed schema versions, duplicate UIDs, unknown creature IDs, NaN/infinite balances, and future schema versions; confirm safe normalization or fail-closed behavior.
- [ ] Confirm an active session refreshes its lease on autosave even when the profile is clean.

## Known prototype limitations

- Session leases are custom code and have not yet passed real multi-server, crash-recovery, or DataStore-throttling tests. Treat persistence as experimental and not launch-ready.
- Schema 0 / unversioned legacy profiles are normalized only when they use the original field shape. There is no general migration framework for future schema changes; unsupported intermediate/future versions fail closed.
- The capture prompt is a temporary interaction, not final custom UI.
- The creature's prompt re-enables on the same model after a delay. A production spawn manager must own actual despawn/respawn, population, and presentation.
- The functional HUD is temporary and does not replace the required left-side simulator navigation.
- Upgrade purchases, trading, gamepasses, hoverboard movement, and full collection UI are not included in this first slice.
