# Vendored dependencies

## ProfileStore

- Upstream: https://github.com/MadStudioRoblox/ProfileStore
- Pinned upstream commit: `45c9847cbcf1fc260369c50eb335aba7c35aecdd`
- Source: `ProfileStore.luau`
- License: Apache License 2.0, included as `ProfileStore.LICENSE`
- Local source modifications: none at the time this file was added.

ProfileStore provides player-profile sessions, session locking, autosaving, conflict handling, retry behavior, and server-shutdown handling. ABYSS wraps it in `src/server/DataService.lua` so game systems do not access the dependency directly.

Do not replace this pinned file with an unreviewed newer copy. Review upstream changes and update the pin intentionally. The library still requires integration testing in a separate Roblox test place; using it does not by itself prove the ABYSS adapter is correct.
