# QuipClub

**Working title:** QuipClub  
**Tagline:** Your crew. Your answers. Your chaos.

QuipClub is a UI-only Roblox social party game where friends play short, lively rounds built around guessing each other's answers, predicting the group's choices, and seeing how the room thinks.

It is not a 3D simulator. Players do not walk around a map or control an avatar as the core game. The experience is presented through a polished, full-screen 2D interface.

## Core promise

Turn a group of friends into a great game night in seconds: join a party, pick a mode, answer a fun prompt, predict the others, and reveal everyone's choices together.

## First playable version

- 2–8 players per server.
- A high-quality home screen and party lobby.
- Invite affordance using supported Roblox platform features.
- Curated question packs.
- One fully functional mode: **Guess My Answer**.
- A rotating Spotlight player.
- Private answer selection, group predictions, synchronized reveal, server-side scoring, and replay.
- Desktop, tablet, phone, and gamepad-aware UI.

Later modes: Majority Rules, This or That, and Most Likely To. They are not MVP blockers.

## Design direction

The interface should feel like a premium, playful party app brought into Roblox: confident typography, expressive color, beautifully composed cards, layered panels, tasteful gradients, crisp iconography, subtle motion, and excellent responsive behavior. It must not look like the default Roblox menu or a generic admin dashboard.

See:
- `SOCIAL_GAME_DESIGN.md`
- `UI_DESIGN_SYSTEM.md`
- `TECHNICAL_ARCHITECTURE.md`
- `CONTENT_SAFETY.md`
- `IMPLEMENTATION_ROADMAP.md`
- `CLAUDE_TASK.md`

## Development setup

The active branch is `game/quipclub-ui-party`. The branch was created from the previous project branch to preserve repository history. The old ABYSS instructions and implementation are legacy material and are not part of QuipClub.

The Rojo mapping in `default.project.json` is intentionally detached from the old ABYSS place IDs. Do not add the old place or universe IDs back. Build a local QuipClub place first. Create/select a new Roblox experience before any publishing.

## Important
The title is a working title, not a confirmed trademark or guaranteed Roblox name availability. Do a final Roblox title/group search before release.

Do not publish, spend Robux, buy assets, or overwrite the former ABYSS experience.
