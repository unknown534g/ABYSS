# Contributor instructions for ABYSS

These instructions apply to ChatGPT, Claude, Gemini, coding agents, and human contributors.

## Before working

1. Read `README.md`, `GAME_DESIGN.md`, `PROJECT_STATE.md`, `TASKS.md`, and `AI_WORKFLOW.md`.
2. Check the latest commit and current task status. Do not assume an old conversation or plan describes the current Studio state.
3. Identify whether the task is documentation-only, local source-code work, or a Roblox Studio change.
4. If the Roblox Studio state cannot be inspected, say so. Do not invent hierarchy items, scripts, assets, test results, or completed work.

## Editing rules

- Only one AI assistant or person should actively modify the Roblox Studio place at a time.
- Make the smallest safe change that completes the assigned task.
- Inspect existing instances and scripts before creating replacements.
- Preserve backups and existing assets. Do not delete, overwrite, publish, or upload without explicit approval.
- Do not create real paid products, spend Robux, or change monetization settings without explicit approval.
- Keep server-side validation for captures, inventory, currency, trading, unlocks, and purchases.
- Never trust client-provided prices, rewards, ownership, or progression.
- Avoid unnecessary dependencies and avoid hard-coded IDs when a configuration value is appropriate.
- Do not add credentials or private tokens to source files, commits, issues, or logs.

## Visual quality

- The target style is stylized cartoon low-poly, not realistic.
- Avoid using plain cubes, default Parts, or primitive blockouts as final art.
- Temporary blockouts are acceptable only when clearly named and tracked for replacement.
- Use coherent silhouettes, deliberate color palettes, readable landmarks, and consistent scale.
- Keep the experience performant on mobile. Use effects sparingly and intentionally.

## Completion and handoff

At the end of every task:

1. List the exact files, scripts, instances, or assets changed.
2. State what was tested and what was not tested.
3. Record errors, blockers, and remaining work.
4. Update `PROJECT_STATE.md` and `TASKS.md` when implementation status changes.
5. Update `GAME_DESIGN.md` only when the agreed design changes.
6. Commit and push source/document changes when the repository workflow is available.
7. Do not claim a feature is complete merely because code was drafted. Distinguish implemented, tested, and verified.

## Important integration boundary

GitHub is the shared record for project documents and any source code deliberately committed to it. GitHub access does **not** automatically connect an assistant to another assistant's local MCP session or to Roblox Studio. Do not claim live synchronization unless it has actually been configured and tested.
