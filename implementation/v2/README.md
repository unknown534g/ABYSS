# ABYSS v2 implementation pack

This folder contains a reviewable, source-controlled first gameplay slice. It is intentionally separate from the live Roblox place and from the existing starter scripts.

## Scope

- Server-authoritative player coins and creature collection.
- DataStore-backed player snapshots with safe load/save wrappers.
- Server-bound creature capture prompts using tagged creature models.
- Client HUD feedback and snapshot rendering.
- A small integration contract for Claude to connect this code to Studio.

## Roblox integration

These are source files, not proof of a live Studio installation. Map them into Roblox Studio as follows:

- `src/shared/Config.lua` -> `ReplicatedStorage/ABYSS_V2/Shared/Config`
- `src/shared/CreatureCatalog.lua` -> `ReplicatedStorage/ABYSS_V2/Shared/CreatureCatalog`
- `src/server/DataService.lua` -> `ServerScriptService/ABYSS_V2/Services/DataService`
- `vendor/ProfileStore.luau` -> `ServerScriptService/ABYSS_V2/Vendor/ProfileStore`
- `src/server/CaptureService.lua` -> `ServerScriptService/ABYSS_V2/Services/CaptureService`
- `src/server/CreatureSpawnService.lua` -> `ServerScriptService/ABYSS_V2/Services/CreatureSpawnService`
- `src/server/Main.server.lua` -> `ServerScriptService/ABYSS_V2/Main.server.lua`
- `src/client/Main.client.lua` -> `StarterPlayer/StarterPlayerScripts/ABYSS_V2/Main.client.lua`

The bootstrap creates its own remotes under `ReplicatedStorage/ABYSS_V2/Remotes`. It does not rename, delete, or overwrite the existing starter remotes or scripts.

## Creature model contract

Tag each capturable creature Model with CollectionService tag `ABYSS_CaptureCreature`. Set these Model attributes:

- `CreatureId`: key from CreatureCatalog, e.g. `sunny_guppy`
- `DisplayName`: optional display override

Each model must have a BasePart (normally its PrimaryPart). The server creates a ProximityPrompt on that part if one is not already present. The prompt is a temporary integration surface; replace its visuals with the final custom interaction UI later.

## Important boundaries

- The spawn manager is a runtime system, not a substitute for final creature art. It does not create creature meshes. Claude must produce/import actual creature Models before a zone's spawn points can populate.
- This pack does not create final map art, creature meshes, hoverboard physics, Gamepasses, or the finished simulator UI.
- Persistence uses the pinned ProfileStore dependency for session locking, autosaving, and shutdown handling. The isolated store is `ABYSS_V2_PROFILESTORE_TEST_PlayerData`. ProfileStore.Mock is the default in **all environments**, so enabling the v2 scripts cannot access a real DataStore accidentally. For a dedicated, unpublished persistence-test place only, explicitly set `AllowLiveDataStore = true` and set `LiveDataStorePlaceId` to that exact test place ID. The adapter refuses live access if the place ID does not match, if it matches the production place ID, or if the store name lacks `TEST`. Never use production player data.
- No GamePass IDs or Robux prices are defined.
- Keep this pack side-by-side until Claude integrates and tests it in Studio. The ProfileStore source is pinned in `vendor/README.md` and its Apache 2.0 license is included.
- Do not publish, upload assets, delete backups, or replace the current map as part of this integration.

## Test checklist

See `TEST_PLAN.md`. A successful source commit is not equivalent to a successful Roblox Play test.
