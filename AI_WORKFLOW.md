# ABYSS - AI Collaboration Workflow

## Purpose

Coordinate Claude, ChatGPT, Gemini, and the owner around one full-game plan, with one active Roblox Studio writer at a time.

## Shared source of truth

Before working, read:
1. README.md
2. STYLE_GUIDE.md
3. AGENTS.md
4. GAME_DESIGN.md
5. PROJECT_STATE.md
6. TASKS.md
7. CURRENT_HANDOFF.md

The private repository may not be readable through every assistant's fetch integration. If Claude cannot access it, the owner can paste CURRENT_HANDOFF.md or ChatGPT can provide the latest project notes. Never ask for a personal access token in chat. CURRENT_HANDOFF.md is the definitive resume point after usage limits or interrupted sessions.

## Roles

- **Claude:** primary Roblox Studio and Blender implementer when its MCP connections are available. Owns the implementation/test loop and reports exact changes.
- **ChatGPT:** product planning, visual/design review, technical review, debugging support, and shared GitHub documentation updates. Do not assume ChatGPT has access to Claude's local Studio/Blender MCP connection.
- **Gemini:** optional independent design/code review.
- **Owner:** sets product direction and approves consequential actions.

Only one agent should modify the Roblox Studio place at a time. Other assistants can review docs/code without touching the live place.

## Project direction

This is a full-game build, not a sequence of disconnected experiments. Work through the roadmap in TASKS.md, maintaining quality across environment art, UI, gameplay, progression, and technical systems.

The owner has explicitly said the current map/design/UI quality is poor. Treat current map and HUD as prototypes, not as approved final foundations. Create new prototypes beside existing content and preserve all current work/backups until a replacement is reviewed and accepted.

Use Blender MCP for custom low-poly environment kits, creatures, portals, and hero props where available. Do not make default Parts or cube clusters the final visible art. If Blender/MCP is unavailable, state the blocker and prepare a clear asset/design specification rather than pretending the assets were built.

## Handoff format

Every task handoff must include:
- Objective and acceptance criteria.
- Exact Roblox place and Studio mode.
- Exact instances/scripts/assets changed.
- What is implemented versus merely drafted.
- What was tested, how, and results.
- Known bugs and unresolved issues.
- Save state and whether anything was published (normally do not publish).
- Next task from TASKS.md.

## Studio change protocol

1. Confirm the correct place is open.
2. Check the latest PROJECT_STATE.md and TASKS.md.
3. Inspect existing objects/scripts before editing.
4. Preserve backups and current prototypes.
5. Make a coherent, reviewable implementation step.
6. Test in Play mode and inspect Output.
7. Save reviewed Studio work when appropriate; do not publish without approval.
8. Update project notes and release Studio control before another agent writes.

The owner does not need to approve every ordinary code or design step. Continue through routine planned milestones. Stop and ask only before consequential actions listed below.

## GitHub and local source workflow

The GitHub repository is the shared record for documents and source code deliberately committed to it. A connector does not automatically sync the live cloud place or another assistant's private MCP session.

For source-code collaboration, configure a deliberate Git workflow (for example GitHub Desktop + VS Code) after confirming how Roblox scripts are exported/synced. Do not assume scripts in the cloud place are mirrored to GitHub.

## Owner approval required

Get explicit approval before:
- Publishing/updating the public Roblox experience.
- Deleting backups or existing project content, or replacing the current environment with a new one.
- Uploading new assets to Roblox.
- Spending Robux or creating/configuring paid products.
- Making irreversible changes to player data/economy.
- Changing repository visibility or access.

Routine implementation, creating a side-by-side prototype, writing/testing scripts, and preparing local Blender assets can proceed without asking for approval at every sub-step.

## Cost and tool limits

GitHub, Blender, and MCP integrations do not increase an AI service's usage allowance. Use concise handoffs and repository state to avoid repeated context. If a tool is unavailable, report it and continue with safe work that does not require that tool.

## Honest reporting

Always distinguish planned, drafted, locally created, applied in Studio, saved, tested, and verified. Never claim a feature or asset is complete without evidence.


## Multi-model collaboration rules

Multiple AI models may contribute to ABYSS, but they do not automatically share tools, local files, or live sessions. Give every model the latest project documents and a clearly scoped task.

Suggested capability split:
- **Claude:** current primary operator for the local Blender MCP and Roblox Studio MCP connections. Builds local meshes, imports approved assets, edits the live Studio place, and runs implementation tests.
- **ChatGPT:** can work directly with the connected private GitHub repository for project documentation, design specifications, task tracking, code drafting, and code review. ChatGPT does not currently have direct access to the owner's local Blender/Roblox Studio MCP connection in this workflow.
- **Gemini or another model:** can contribute independent visual critique, design alternatives, architecture reviews, test plans, and code review if given repository access or the relevant files. Direct Studio/Blender editing requires its own compatible local tool integration and explicit setup.

### Safe collaboration model
1. The repository is the shared source of truth for plans, scripts deliberately committed to GitHub, and verified project status.
2. Assign separate tasks to models. Avoid two models editing the same file or Blender project at once.
3. Use separate Git branches/patches for parallel code contributions, then review and merge into the default branch.
4. Only one designated integration operator may write to the live Roblox Studio place at a time. Currently that is Claude.
5. Other models can review code, prepare scripts, write documentation, critique screenshots, and produce implementation plans without touching the live Studio place.
6. A repository update does not automatically sync scripts into the Roblox cloud place. Establish and test a deliberate source sync/export workflow before relying on live multi-agent code integration.
7. Every handoff includes the commit/hash, exact changed files, test evidence, and next task.

Do not promise that "all models are connected" until each model's actual repository and tool access has been tested. The collaboration is shared work through versioned files, not a live group chat between models.


## Updated product mechanics

The owner clarified that the game is an underwater-themed cartoon simulator/adventure with **ground-based walking/running**, not underwater swimming. Hoverboards are a key traversal/progression system. The UI includes a left-side simulator navigation rail, with a dedicated Gamepasses panel and Hoverboards panel. These requirements are documented in GAME_DESIGN.md and STYLE_GUIDE.md and override older swimming/dive wording. Every model should read the updated docs before implementation.


## Shared ABYSS system specs

For hoverboard implementation, read HOVERBOARD_SPEC.md. For all simulator menu, Gamepasses, and UI implementation, read SIMULATOR_UI_SPEC.md. ChatGPT has created these files as the shared implementation contracts. Claude remains the primary live Studio operator; other models may draft/review independently.


## Current external access status

The connected GitHub integration has been verified with admin/maintain/push permissions on the private ABYSS repository. Context7 and Superpowers connections were confirmed by the owner on 2026-12-20. Use Context7 to check current Roblox Creator Hub/API guidance before implementing platform-dependent code, and use Superpowers for structured implementation and verification where its workflow is exposed. Figma remains optional and is not connected. No direct Claude or Gemini model orchestration integration, Roblox Studio MCP, or Blender MCP is available in this ChatGPT session. Claude remains the local Blender/Studio implementer.
