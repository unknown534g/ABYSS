Continue with the new game specified in `ODD_AND_FOUND/CLAUDE_TASK.md` on branch `game/odd-and-found`.

Read the active The Clue Bureau specification files once, in the order listed in `ODD_AND_FOUND/CLAUDE_TASK.md`, then implement the roadmap in order. The product working title in the current spec is **The Clue Bureau**.

Critical: create a fresh Roblox place at `D:\ClueBureau.rbxl`. Do not open, modify, reuse, overwrite or publish `D:\QuipClub.rbxl` or any previous project. The current task is a new game, not a QuipClub feature update.

Keep the design UI-first with a polished 2.5D office built mainly from layered 2D illustrations and ScreenGui. All human characters and coworkers must be drawn 2D art, never Roblox avatars or 3D character models. ViewportFrames are optional for non-character props only. No walkable 3D world. Make solo play complete; co-op is optional.

Implement one polished starter case, **The Moonlight Medal Mix-Up**. The first-time player must perform a meaningful observation and record a useful clue within 60 seconds, without a long tutorial, fake reward, exaggerated praise, confetti spam or purchase prompts. After the first case, let the player choose one of three clearly differentiated NPC coworkers and one office identity detail.

Prioritize a working end-to-end experience over a large feature count. Follow the monetization boundary: no live shop, product IDs, purchase prompts, paid hints, paid random hiring or pay-to-win. Design later revenue around optional, clearly previewed cosmetics and fixed story expansions only.

Save frequently. Test the first case from start to resolution, verify first-minute onboarding, inspect phone/desktop layouts, and report exactly what is implemented, tested and still blocked. Do not publish or spend Robux.


Social features are part of the design: implement optional 2–4 player Co-op Investigation and friendly Case Race competition according to `COOP_AND_COMPETITION.md`, but follow the roadmap. Do not delay the first polished solo case. Co-op must share one evidence board and allow friends to find clues together. Competition must use identical fixed case versions and fair scoring, with accuracy/evidence quality ahead of speed.


Social mode design is fully specified in `COOP_AND_COMPETITION.md`. Do not start with co-op matchmaking; first ship the complete solo case and initial identity choices, then implement 2–4 player shared investigation and finally Case Race scoring. The first sendable entry point is the root `CLAUDE_START_PROMPT.md`.
