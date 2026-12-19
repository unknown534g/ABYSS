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

## Known prototype limitations

- No cross-server session lock yet. Do not treat this persistence layer as launch-ready.
- No schema migration framework beyond normalizing to the current schema.
- The capture prompt is a temporary interaction, not final custom UI.
- The creature's prompt re-enables after capture; a production spawn manager should own creature respawn and presentation.
- The functional HUD is temporary and does not replace the required left-side simulator navigation.
- Upgrade purchases, trading, gamepasses, hoverboard movement, and full collection UI are not included in this first slice.
