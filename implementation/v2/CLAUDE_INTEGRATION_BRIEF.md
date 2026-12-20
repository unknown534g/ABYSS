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
3. Create `ServerScriptService.ABYSS_V2.Services` and add DataService + CaptureService ModuleScripts.
4. Add `Main.server.lua` under `ServerScriptService.ABYSS_V2`.
5. Add `Main.client.lua` under `StarterPlayer.StarterPlayerScripts.ABYSS_V2`.
6. Confirm the root/shared/vendor/services folders exist before starting the server bootstrap.
7. Tag a temporary test creature Model with `ABYSS_CaptureCreature`, set `CreatureId = sunny_guppy`, and place it on a walkable path.
8. Leave `UseMockDataStoreInStudio = true` for ordinary Studio Play tests. For persistence tests only, use a separate test place, set that flag to false there, and enable API access for that test place only.

## Important implementation notes

- The HUD is a functional placeholder only. It is not the approved final UI.
- The capture prompt is temporary. Do not call it final interaction design.
- The server selects creature rewards and catch chance. Never add a client-side reward remote.
- The pinned ProfileStore dependency handles profile sessions, session locking, autosaving, and shutdown saving. The ABYSS adapter still needs Studio and separate-test-place verification.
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
