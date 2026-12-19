# ABYSS - AI Collaboration Workflow

## Purpose

Use one shared repository so ChatGPT, Claude, Gemini, and the project owner can work from the same written record instead of repeatedly reconstructing context from chat history.

## Shared source of truth

Before starting work, every assistant should read:
1. `README.md`
2. `AGENTS.md`
3. `GAME_DESIGN.md`
4. `PROJECT_STATE.md`
5. `TASKS.md)

After implementation, update the relevant files and commit the changes. When two documents disagree, inspect the live project and ask the owner before making a consequential design decision.

## Suggested role split

- **Claude:** primary Roblox Studio implementer when its Roblox Studio MCP connection is available.
- **ChatGPT:** planning, design review, code review, documentation, debugging support, and GitHub project-state updates. Do not assume ChatGPT has access to Claude's local Studio MCP connection.
- **Gemini:** optional second reviewer for design, code, and test plans.
- **Project owner:** approves consequential changes, publishing, paid products, Robux spending, and asset uploads.

These are suggested roles, not hard technical restrictions. The critical rule is that only one agent should write to Roblox Studio at a time.

## Handoff format

When handing a task to another assistant, provide:
- Task and intended outcome.
- Current branch and latest commit.
- Exact files, scripts, and Studio instances changed.
- What has been tested and the test result.
- Known errors and unresolved questions.
- Next recommended task.

The receiving assistant must read the latest repository state rather than relying only on pasted chat history.

## Studio change protocol

1. Announce which assistant is currently modifying Studio.
2. Confirm the correct place is open.
3. Inspect the target hierarchy and scripts.
4. Preserve backups and make a small, reviewable change.
5. Test in Studio and record the result.
6. Update `PROJECT_STATE.md` and `TASKS.md`.
7. Clearly hand off Studio control before another assistant edits.

Do not run two Studio-writing agents concurrently. This can cause conflicting edits or lost work.

## GitHub and local project syncing

The GitHub repository is private and is the shared record for documents and source code that are deliberately committed.

A GitHub connector can read or write repository files when it has permission. This does not automatically:
- Connect ChatGPT to Claude Desktop's local MCP server.
- Connect GitHub to the live Roblox Studio place.
- Sync a local VS Code folder unless a Git client or other sync workflow is configured.
- Make changes in Studio simply because a repository document changed.

For source-code collaboration, use a local Git workflow (for example, GitHub Desktop with VS Code) and deliberately commit and push changes. Confirm the actual Roblox project file/source workflow before assuming scripts in the cloud place are mirrored to the repository.

## Cost and usage limits

GitHub, Blender, and MCP integrations can reduce repeated setup and context sharing, but they do not increase an AI service's token allowance or usage limit. Free plans may have usage caps. Do not claim there is an unlimited free-token workaround.

## Owner approval required

Get explicit approval before:
- Publishing or updating the live Roblox experience.
- Deleting backups or existing project content.
- Uploading new assets to Roblox.
- Spending Robux or creating/configuring paid products.
- Making irreversible changes to player data or economy.
- Sharing the private repository or changing its access.

## Honest reporting

Always distinguish:
- Planned.
- Drafted but not applied.
- Applied in local files.
- Applied in Roblox Studio.
- Tested.
- Verified in a multiplayer or live environment.

Never claim a task is complete without the relevant evidence.
