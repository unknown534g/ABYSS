Repository:
https://github.com/unknown534g/The-Clue-Bureau.git

Checkout branch: game/odd-and-found

Read CLAUDE_TASK.md and AGENTS.md, then read only the active files listed in ODD_AND_FOUND/CLAUDE_TASK.md. Do not inspect unrelated legacy documents or other branches.

## Goal: a playable 10-minute vertical-slice prototype

Create a completely new Roblox Baseplate place and save it as D:\ClueBureau.rbxl.

Do not open, modify, reuse or overwrite D:\QuipClub.rbxl. Do not reuse QuipClub code, assets, UI, IDs, remotes or game logic. Work only in the new place.

Build only this first playable slice:

1. A polished, simple 2.5D detective office home screen. Use a strong ScreenGui layout with layered cards and a small ViewportFrame diorama only if it is quick and reliable. No walkable 3D world.
2. One complete solo case: The Moonlight Medal Mix-Up.
3. Three clear evidence interactions: inspect the fair photo, compare the event schedule, and inspect the mislabeled padded box / prop checklist.
4. A simple evidence notebook that records discoveries.
5. A fair final deduction with clear answer choices and a concise explanation of why the answer is correct.
6. Within the first 60 seconds, the player must make one genuinely useful observation and see it recorded as their first lead. Use understated feedback: clue card slides into the file, a small stamp appears, and progress updates to "1 lead found". No corny praise, fake reward, confetti spam, long tutorial or shop popup.
7. After solving the case, show a casebook stamp and let the player choose one of three starter NPC coworkers. Show one simple office identity choice if time allows.

## Hard scope limit

Time-box implementation to about 10 minutes. Prioritize a working end-to-end case over perfect art or future features. Do not build co-op, Case Race, leaderboards, DataStores, a shop, extra cases, a full hiring economy, visitor system or complex progression now. Those systems are already designed in the specs and belong to later milestones. Keep the architecture clean enough to add them later.

Use only a small number of scripts and components. Avoid unnecessary frameworks, repeated inspections, extra research and long planning. Do not create nonfunctional buttons or placeholder systems. If the full slice cannot fit, finish the playable case loop first and clearly list what remains.

## Test and handoff
- Save D:\ClueBureau.rbxl.
- Press Play and complete the case from start to solution.
- Confirm the first meaningful clue is recorded within 60 seconds.
- Check desktop layout and one narrow/mobile layout.
- Check Output for errors.
- Report exactly what is implemented, what was actually tested, and any blockers.

Do not publish, spend Robux, create live Marketplace products or configure purchase IDs.