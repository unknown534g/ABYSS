# ABYSS development toolchain

This setup is intentionally **source-only and v2-scoped**. It does not import or manage the legacy map, terrain, uploaded assets, or production UI. It does not publish anything.

## Pinned tools

- Rojo CLI: 7.8.1
- StyLua: 2.7.0
- Luau Language Server: 1.71.0 (CI analysis and optional editor diagnostics)
- Roblox Studio's built-in MCP server for the connected AI client

Tool versions are pinned in `rokit.toml` and the GitHub Actions workflow. Update them deliberately and verify CI before adopting a new release.

## What the Rojo project manages

`default.project.json` maps only the first isolated ABYSS v2 source slice:

- `ReplicatedStorage/ABYSS_V2/Shared`
- `ServerScriptService/ABYSS_V2/Vendor`
- `ServerScriptService/ABYSS_V2/Services`
- `ServerScriptService/ABYSS_V2/Main`
- `StarterPlayer/StarterPlayerScripts/ABYSS_V2/Main`

The server and client bootstrap scripts are deliberately created with `Disabled = true`. Claude must inspect and test the v2 hierarchy before enabling them.

Every mapped level has `$ignoreUnknownInstances: true`. This is a critical safety setting: Rojo must preserve all unmapped existing Studio instances rather than treating this source-only project as the owner of the entire game. The default is `false` when `$path` is specified, and that can delete unknown instances. Never change these flags to `false` for this project. The project is restricted to place ID `133167205383260` through both `placeId` and `servePlaceIds`.

**Do not change this into a full-place Rojo project without a separate migration plan. Do not add Workspace, Terrain, Lobby, Lighting, StarterGui, or legacy objects to this mapping unless intentionally scoped and reviewed.**

## Windows setup (one time)

1. In PowerShell, run the official Windows installer from the Rokit project: `Invoke-RestMethod https://raw.githubusercontent.com/rojo-rbx/rokit/main/scripts/install.ps1 | Invoke-Expression` (official source: https://github.com/rojo-rbx/rokit).
2. Close and reopen PowerShell so the updated PATH is loaded. Check `rokit --version`.
3. Open PowerShell in the ABYSS repository root and run `rokit install`. It installs the pinned Rojo and StyLua versions from `rokit.toml`.
4. Run `rojo --version` and `stylua --version` to confirm the pinned versions.
5. Install the Rojo Studio plugin with `rojo plugin install`.
5. Install the VS Code extensions:
   - Rojo: `rojo-rbx.vscode-rojo`
   - Luau Language Server: `JohnnyMorganz.luau-lsp`
6. Open the repository folder in VS Code.

The official Rojo installation guidance and Rokit setup are linked below.

## Safe first connection

1. Ensure only Claude is writing to Roblox Studio. Do not connect ChatGPT, Gemini, or another editor/agent as a second Studio writer.
2. Open the ABYSS place and verify the PlaceId is `133167205383260`.
3. Save a local backup copy before syncing.
4. In a PowerShell terminal at the repository root, run `rojo serve default.project.json`.
5. In Roblox Studio, open the Rojo plugin and connect to the local server.
6. Inspect the Explorer tree. Confirm only the listed `ABYSS_V2` folders/scripts are added or updated.
7. Confirm the server and client bootstrap scripts remain disabled. Do not enable either until Claude has validated all dependencies and is ready to run the isolated v2 test.
8. Only then may Claude make a deliberate Play-mode test and inspect Output.

Stop immediately if Rojo reports a PlaceId mismatch, if the mapped paths differ from this document, or if unrelated instances are being removed or modified. Do not publish or upload with Rojo.

## Roblox Studio MCP

The preferred route is Roblox Studio's **built-in MCP server**, rather than the older standalone/community MCP server where both would overlap.

In Roblox Studio:
1. Open Assistant.
2. Open Assistant settings / Manage MCP Servers.
3. Enable **Studio as MCP server**.
4. Use Quick Connect for Claude Desktop if supported by the installed Claude version, or follow the current official JSON configuration shown by Studio.
5. Restart Claude Desktop if required.
6. Ask Claude to list open Studio windows and verify the exact ABYSS place before making changes.

Keep the existing Blender MCP configuration separate. Do not delete the old MCP entry until the built-in Studio MCP connection is proven working in Claude.

## Roblox Studio Playtest Agent (optional Beta)

If the installed Studio build exposes **Playtest Agent** under **File → Beta Features**, enable it and use it as a separate gameplay smoke tester. Roblox describes this as a dedicated playtest subagent that can carry out tasks such as traversing the experience and interacting with gameplay; its work is separate from the connected coding model's token/context budget. It is a Beta feature and may not be available to every account/build.

Use it for repeatable, bounded checks such as:
- Spawn at the intended Hub spawn.
- Walk the main route and find each world gate.
- Approach a creature and attempt a capture.
- Ride/dismount a hoverboard once that system exists.
- Return to the Hub and report stuck points or broken interactions.

The Playtest Agent is a tester, not a second project writer. Do not let it edit scripts, alter map geometry, upload assets, change monetization, or publish. Keep Claude as the only agent making live Studio edits. Capture its exact test steps/results and verify important failures using Studio Output and screenshots. It does not replace multiplayer, mobile, persistence, or human visual acceptance testing.

Official announcement: https://devforum.roblox.com/t/studio-beta-studio-assistant-mcp-playtest-agent/4566767

## VS Code Luau Language Server

The workspace settings in `.vscode/settings.json` point the Luau LSP at this Rojo project. Open the repository root, not a subfolder, so `default.project.json` and the sourcemap can be found.

GitHub Actions validates the isolated Rojo build and sourcemap using pinned Rojo 7.8.1, runs StyLua 2.7.0 verification, then runs Luau LSP 1.71.0 analysis with the public Roblox API type definitions and the generated Rojo sourcemap. These are static checks and project-structure validation, not a substitute for Studio Play tests. The optional Studio Playtest Agent can reduce repetitive smoke-test work, but it does not replace acceptance tests.

## Useful commands

```powershell
rokit install
rojo --version
stylua --version
rojo build default.project.json --output .\build\ABYSS_V2_SourceOnly.rbxlx
rojo sourcemap default.project.json --output .\sourcemap.json
rojo serve default.project.json
```

The source-only build is a validation artifact and is **not** a replacement for the actual ABYSS place. Do not open it and publish it as the game.

## References

- Roblox Studio MCP: https://create.roblox.com/docs/studio/mcp
- Roblox AI on Roblox: https://create.roblox.com/docs/ai/accelerated-workflows
- Roblox Rojo guide: https://create.roblox.com/docs/projects/rojo
- Rojo project format: https://rojo.space/docs/v7/project-format/
- Rojo install: https://rojo.space/docs/getting-started/installation/
- Rokit: https://github.com/rojo-rbx/rokit
- Luau LSP: https://github.com/JohnnyMorganz/luau-lsp
- Luau LSP Studio companion: https://create.roblox.com/store/asset/10913122509
