# QuipClub — AI Workflow

## Roles
- Claude is the primary implementer for source code and Roblox Studio.
- Other models may provide read-only design, code, or UI reviews.
- Only one agent may write to the Studio place at a time.
- Do not let multiple sessions edit the same Roblox place or same files concurrently.

## Review cycle
1. Claude completes one coherent milestone.
2. Save source and Studio state.
3. Produce a concise diff, screenshots, test notes, and known issues.
4. Reviewers independently critique only the supplied evidence and code.
5. Claude evaluates the feedback and implements selected fixes.
6. Re-test the affected behavior.

## Cost and permissions
- Use only genuinely free model endpoints and tools unless the owner explicitly approves a cost.
- Never add a payment method, enable billing, spend Robux, or buy assets.
- Never place tokens or API keys in GitHub or source files.
- If an integration's cost or permissions are unclear, do not use it.

## Source of truth
`CLAUDE_TASK.md` and the QuipClub documents listed there supersede all former ABYSS instructions.
