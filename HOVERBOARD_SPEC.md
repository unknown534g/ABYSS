# ABYSS - Hoverboard System Specification

Status: implementation specification, not implemented yet.

## Purpose

Hoverboards are a signature traversal and progression feature. ABYSS players walk and run normally on solid ground; hoverboards let them move faster, explore routes, and express their style. This is not underwater swimming.

## Player experience goals

- Summon, mount, ride, boost, brake, and dismount with responsive feedback.
- Feel fast and playful without becoming uncontrollable.
- Work on walkable paths, gentle slopes, ramps, bridges, and broad platforms.
- Have distinctive visual styles, trails, idle effects, and audio.
- Support keyboard/mouse, gamepad, and touch controls.
- Preserve normal walking as a fully usable default movement mode.

## Movement states

1. OnFoot: normal Roblox character movement.
2. Mounting: short transition/animation; prevent duplicate mount requests.
3. Riding: board follows walkable ground and responds to steering.
4. Boosting: temporary speed/visual boost with cooldown or energy rule.
5. Dismounting: safe transition back to normal movement.
6. Disabled/Blocked: board cannot be mounted in restricted UI/interaction states, narrow scripted interiors, or invalid character states.

State changes must be explicit and resilient to death, respawn, teleport, character removal, and leaving the game.

## Controls

### Keyboard and mouse
- Board toggle/mount: configurable key, default candidate Q (finalize after conflict check).
- Direction: standard movement input.
- Boost: Shift (candidate).
- Dismount: same toggle or Space (choose one clear behavior; don't overload jump unexpectedly).

### Controller
- Mount/dismount and boost use clear mapped buttons.
- Preserve camera and normal movement controls where possible.

### Mobile
- Visible, thumb-friendly mount and boost buttons.
- Buttons should not cover jump, thumbstick, chat, or essential UI.
- Provide a clear on-screen dismount control.

## Board catalog and progression

Use data-driven board definitions. Each board should have:
- Stable internal ID and display name.
- Model/asset reference.
- Rarity or unlock tier (optional).
- Unlock type: free starter, earned coins, quest, progression, or Gamepass.
- Base speed, acceleration, steering/handling, boost strength, and boost duration/cooldown.
- Cosmetic options: color, trail, glow/effect, board trim.
- Owned/equipped state stored server-side.

Example design tiers (not final numbers):
- Starter board: free, balanced, easy control.
- Reef board: earned with early coins or quests.
- Current board: improved handling/boost, mid progression.
- Abyss board: high-tier earned board, visually striking but balanced.
- Premium boards: mainly cosmetic identity; never required to access a region.

Do not invent prices, pass IDs, or final stats. Tune through Play tests.

## Multiplayer and security

- Server validates ownership/unlock before allowing a board to mount.
- Server validates requested board ID against the catalog and player's saved data.
- Enforce one active board per player.
- Apply server-side movement/speed bounds and reject impossible boost spam or invalid state transitions.
- Prevent a client from claiming ownership, selecting an unowned board, or granting itself speed/currency.
- Clean up board instances and state on dismount, death, respawn, teleport, and PlayerRemoving.
- Avoid trusting client-provided prices, stats, ownership, or reward values.
- Test latency and two-player interactions.

Implementation should use current Roblox-supported physics/network ownership patterns after consulting current official documentation. Do not select deprecated movers or rely on unvalidated client-only movement authority.

## Hoverboard UI

The left rail has a Hoverboards entry. Its panel should show:
- Board cards with large, appealing illustrations/rendered thumbnails.
- Name, tier, unlock requirement, and concise stats.
- Owned / Locked / Equipped state.
- Equip button for owned boards.
- Unlock/purchase button for eligible boards, with a clear distinction between in-game currency and Robux.
- Color/trail customization if available.
- Current equipped board highlighted.

The panel should not hide the world more than necessary and must work on mobile.

## Feedback and polish

- Clear mount and dismount transitions.
- Small dust/bubble/energy effects that match the cartoon world.
- Boost trail and audio cue.
- Cooldown/readiness indicator.
- Collision feedback that does not launch the player unpredictably.
- Optional board idle animation in the hub.

## Required tests

- Mount/dismount with starter board.
- Walk normally when no board is equipped.
- Board unavailable if player does not own it.
- Spam mount/boost requests.
- Slope, ramp, wall, edge, and low-ceiling behavior.
- Death/respawn/teleport while riding.
- Two players riding simultaneously.
- Mobile controls and camera behavior.
- Check normal walking is not broken after dismount.
- Confirm no swimming/oxygen/dive mechanics were introduced.

## Definition of done

A feature is complete only after a real Play test demonstrates mounting, riding, steering, boosting, dismounting, ownership validation, and cleanup, with desktop and mobile controls reviewed. Record actual test evidence in PROJECT_STATE.md and TASKS.md.
