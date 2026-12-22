# QuipClub — Claude Memory and Roblox Studio Reset

This document is the exact reset checklist for moving from ABYSS to QuipClub. It is not permission to delete the user's local source files or backups.

## A. Claude project memory
1. If Claude exposes a project-memory or persistent-memory control, locate entries that specifically describe the ABYSS game, underwater simulator, creatures, hoverboards, Blender map, and old map design.
2. Remove only those ABYSS-project-specific memories if the available memory controls permit it.
3. Replace them with: "The active Roblox project is QuipClub, a 2D UI-only multiplayer social party game. No ABYSS systems, maps, assets, Blender work, creatures, or hoverboards apply."
4. Do not erase unrelated user preferences or other project memories.
5. If Claude cannot edit persistent memory from the current interface, do not claim it has done so. Report that persistent memory must be cleared in Claude's own memory/project settings by the owner. In this session, follow `CLAUDE_TASK.md` and this document as the only current instructions.

## B. Back up before changing Roblox Studio
1. Verify the currently connected place. The former ABYSS place was ID `133167205383260`, universe/game ID `10790568813`.
2. Save the complete existing place locally as `ABYSS_Pre_QuipClub_Reset.rbxlx` (or `.rbxl`) under a dedicated backup folder such as `C:\Users\selim\ABYSS_Assets\_LegacyBackup\`.
3. Verify that the backup exists, its size is non-zero, and it can be reopened or otherwise validated.
4. If backup creation or validation fails, stop before deleting anything.

## C. Clear only the active Studio place
After the backup is verified:
- Remove the old ABYSS map and environment from Workspace, including ABYSS_V2_World, Lobby, Prototype_Shallows, CoralAssets instances, terrain edits, portals/gates, decorative meshes, and diagnostics.
- Remove old ABYSS scripts and folders from ServerScriptService and StarterPlayerScripts.
- Remove old ABYSS RemoteEvents/RemoteFunctions and modules from ReplicatedStorage.
- Remove old ABYSS ScreenGuis and HUDs from StarterGui.
- Remove old ABYSS-only objects from ServerStorage, Lighting, SoundService, Teams, and other services if present.
- Reset old ABYSS-specific lighting/audio settings to neutral defaults.
- Leave a clean, minimal DataModel ready for QuipClub.
- Verify using the Explorer hierarchy and a fresh Play test that no ABYSS game logic or visuals remain.

Do **not**:
- Delete local files from `C:\Users\selim\ABYSS_Assets\`.
- Delete source Blender files, FBX exports, renders, or any backup.
- Delete uploaded Roblox assets from the account/library; remove only old instances/references from this place.
- Delete unrelated account assets or other experiences.
- Publish the cleared place to the old ABYSS universe.

## D. Create a separate QuipClub local place
1. Save the cleared place as a new local file named `QuipClub.rbxlx`.
2. Confirm `default.project.json` has no ABYSS placeId or gameId mapping.
3. Build QuipClub locally.
4. Before release, create/select a separate new Roblox experience for QuipClub. Any publish is a separate owner-approved action.

## E. Reset verification report
Report these items separately:
- Backup path and verified file size.
- Active Studio place ID before reset.
- Exact services/folders cleared.
- Any ABYSS items intentionally retained and why.
- Confirmation that no publish occurred.
- Whether Claude persistent memory was actually cleared, or why that was not possible.
- Local QuipClub place path.
