# Claude integration brief: ABYSS v2 first slice

## Goal

Integrate the source pack in `implementation/v2` into the existing Roblox place as an isolated v2 system. Do not modify the old capture scripts, old remotes, Lobby, Prototype_Shallows, backups, or existing player data.

## Before editing

1. Confirm the Studio place ID is `133167205383260`.
2. Save a local copy of the current place or verify the existing backups are intact.
3. Inspect the existing hierarchy and confirm there is no `ReplicatedStorage.ABYSS_V2` or `ServerScriptService.ABYSS_V2` collision.
4. Copy only the listed implementation files and the pinned vendor dependency. Do not sync the whole repository into the place.

## Integration steps

1. Create `ReplicatedStorage.ABYSS_V2.Shared` and add Config + CreatureCatalog ModuleScripts.
2. Create `ServerScriptService.ABYSS_V2.Vendor` and add `ProfileStore` from `implementation/v2/vendor/ProfileStore.luau`.
3. Create `ServerScriptService.ABYSS_V2.Services` and add DataService, CaptureService, and CreatureSpawnService ModuleScripts.
4. Create `ServerStorage.ABYSS_V2.Creatures`. Add one properly pivoted Model per catalog creature, named exactly by its CreatureId.
5. Tag walkable spawn marker Parts with `ABYSS_CreatureSpawnPoint` and set their `Zone` attribute to the exact catalog zone name. Optional `RespawnSeconds` is clamped by Config.
6. Keep all templates in ServerStorage; do not expose source templates to clients. The spawn manager clones, configures, positions, parents, and only then tags spawned models for capture.
7. A successful catch consumes/destroys the spawned model; a fresh model is selected by weighted catalog pool and respawned at the same point. Do not restore the same static model.
8. Add `Main.server.lua` under `ServerScriptService.ABYSS_V2`.
9. Add `Main.client.lua` under `StarterPlayer.StarterPlayerScripts.ABYSS_V2`.
10. Confirm the root/shared/vendor/services folders exist before starting the server bootstrap.
11. Leave `Config.Persistence.AllowLiveDataStore = false` for all ordinary Studio and game tests. ProfileStore.Mock is now the default in every environment. For an actual persistence test only, use a separate unpublished test place, set `AllowLiveDataStore = true`, and set `LiveDataStorePlaceId` to that exact test PlaceId. The adapter refuses mismatched and production PlaceIds. Enable API access only for that test place.

## Important implementation notes

- The HUD is a functional placeholder only. It is not the approved final UI.
- The capture prompt is temporary. Do not call it final interaction design.
- The server selects creature rewards and catch chance. Never add a client-side reward remote.
- The spawn manager is server-owned. A spawn point creates at most one active creature; a successful capture consumes the model, and a fresh weighted selection respawns after the configured delay.
- The pinned ProfileStore dependency handles profile sessions, session locking, autosaving, and shutdown saving. The ABYSS adapter still needs Studio and separate-test-place verification. ProfileStore.Mock is selected everywhere unless the dedicated test-place allowlist is explicitly configured.
- Do not use the test store for production player data. Do not enable Studio DataStore access in the production place.
- If any existing code already provides a working capture loop, do not run both capture systems on the same creature. Use isolated test models tagged for v2 only.
- Record every script and instance added. Keep old code untouched.

## Required report

Return:
- exact instances created and paths;
- any code edits made during integration;
- Play-mode screenshots of initial HUD, failed capture, successful capture, and updated collection count;
- Output errors/warnings;
- whether DataStore tests were performed and in which test place;
- a clear statement that nothing was published, uploaded, or monetized.
