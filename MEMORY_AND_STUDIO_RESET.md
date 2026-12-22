# QuipClub — Claude Memory and Roblox Studio Reset

This document moves the project from ABYSS to QuipClub. It is not permission to delete the user's local source files, uploaded account assets, or backups.

## A. Claude project memory
1. If Claude exposes a project-memory or persistent-memory control, locate entries that specifically describe the ABYSS game, underwater simulator, creatures, hoverboards, Blender map, and old map design.
2. Remove only those ABYSS-project-specific memories if the available memory controls permit it.
3. Replace them with: "The active Roblox project is QuipClub, a 2D UI-only multiplayer social party game. No ABYSS systems, maps, assets, Blender work, creatures, or hoverboards apply."
4. Do not erase unrelated user preferences or other project memories.
5. If Claude cannot edit persistent memory from the current interface, do not claim it has done so. Report the limitation and follow `CLAUDE_TASK.md` and this document as the only current instructions.

## B. Identify and back up the old ABYSS place
1. Verify the currently connected place. The former ABYSS place was ID `133167205383260`, universe/game ID `10790568813`.
2. Save the complete existing place to a local file named `ABYSS_Pre_QuipClub_Reset.rbxlx` (or `.rbxl`) under `C:\Users\selim\ABYSS_Assets\_LegacyBackup\`.
3. Verify that the backup exists, its size is non-zero, and it can be reopened or otherwise validated.
4. If backup creation or validation fails, stop before clearing anything.

## C. Make a separate local working copy
1. Use Studio's **Save to File As** (or equivalent local-file operation) to create a separate working copy named `QuipClub.rbxlx`.
2. Close or disconnect the original cloud ABYSS place. Open `QuipClub.rbxlx` as the active Studio document.
3. Verify that the active document is the local QuipClub file, not the cloud-connected ABYSS experience.
4. Do not save changes to the old ABYSS cloud place. Do not use Publish, Publish to Roblox, or Save to Roblox for this reset.

## D. Clear ABYSS content from the local QuipClub copy only
After the local copy is open and the backup is verified:
- Remove the old ABYSS map and environment from Workspace, including ABYSS_V2_World, Lobby, Prototype_Shallows, CoralAssets instances, terrain edits, portals/gates, decorative meshes, and diagnostics.
- Remove old ABYSS scripts and folders from ServerScriptService and StarterPlayerScripts.
- Remove old ABYSS RemoteEvents/RemoteFunctions and modules from ReplicatedStorage.
- Remove old ABYSS ScreenGuis and HUDs from StarterGui.
- Remove old ABYSS-only objects from ServerStorage, Lighting, SoundService, Teams, and other services if present.
- Reset old ABYSS-specific lighting/audio settings to neutral defaults.
- Leave a clean, minimal DataModel ready for QuipClub.
- Verify with Explorer and a fresh local Play test that no ABYSS game logic or visuals remain.

Do **not**:
- Delete local files from `C:\Users\selim\ABYSS_Assets\`.
- Delete source Blender files, FBX exports, renders, or any backup.
- Delete uploaded Roblox assets from the account/library; remove only old instances/references from the local QuipClub place.
- Delete unrelated account assets or other experiences.
- Modify or publish changes to the old ABYSS cloud experience.

## E. Reset verification report
Report these items separately:
- Backup path and verified file size.
- Old cloud place ID before reset.
- Confirmation that `QuipClub.rbxlx` is the active local document.
- Exact services/folders cleared from the local copy.
- Any ABYSS items intentionally retained and why.
- Confirmation that the old cloud experience was not modified or published.
- Whether Claude persistent memory was actually cleared, or why that was not possible.
- Local QuipClub place path.
