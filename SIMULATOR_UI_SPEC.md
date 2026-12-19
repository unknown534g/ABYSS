# ABYSS - Simulator UI Specification

Status: visual and interaction specification, not implemented yet.

## Design goal

A colorful, polished simulator-style interface that feels native to ABYSS's cartoon underwater world. Keep the 3D world visible. Use a vertical navigation rail on the LEFT side on desktop, with responsive behavior on mobile.

This is an original ABYSS UI. Do not copy another game's exact layout, icons, cards, colors, or branding.

## Global visual language

- Friendly, colorful, rounded cartoon panels with deliberate hierarchy.
- Clear typography, spacing, icon treatment, borders, shadows, and button states.
- Use the world palette: turquoise/cyan base, coral pink/orange/yellow/purple accents, sea greens, and warm sand/teal neutrals.
- Strong contrast for text and important controls.
- Avoid giant opaque panels, tiny text, default Roblox-looking grey frames, clutter, excessive gradients/glow, and too many simultaneous badges.
- All interface elements should feel like parts of one reusable design system.

## Desktop layout

### Left navigation rail

- Fixed to the left edge, outside the center of the play view.
- Compact vertical rail with icon buttons and readable labels or hover tooltips.
- Clear selected/active state.
- Entries in this order:
  1. Shop
  2. Gamepasses
  3. Hoverboards
  4. Inventory
  5. Collection
  6. Skills
  7. Zones / Worlds
  8. Quests
  9. Settings
- A small ABYSS brand mark at the top.
- Currency display can sit near the rail or in a compact HUD area, but should not dominate the screen.

### Main HUD

Keep only essential, glanceable information visible during normal play:
- Coins/soft currency.
- Active tool/skill.
- Hoverboard mount/boost state when relevant.
- Small interaction prompts and zone/quest progress when relevant.

Do not add an oxygen meter, dive timer, or swim-state indicator.

### Panels

Panels open from the left rail without obscuring the character or key landmarks. Use consistent width, headers, close buttons, content cards, empty states, loading states, and confirmation/feedback patterns.

## Panel specifications

### Shop
- Tabs/categories for earned-currency items, upgrades, tools, cosmetics, and other approved items.
- Every item clearly states what currency is used.
- Price and item ownership are visible.
- Do not use fake scarcity or deceptive countdowns.

### Gamepasses
- Dedicated panel, clearly titled Gamepasses.
- Each card includes icon/art, pass name, exact benefits, price fetched from the platform where supported, and purchase button.
- Clearly distinguish Robux purchases from earned-currency purchases.
- Do not invent GamePass IDs or prices. Store verified IDs in a central configuration after owner approval.
- Use the official `MarketplaceService:PromptGamePassPurchase()` prompt from the player's deliberate button action; never build a fake Robux checkout UI.
- Treat the purchase prompt as UI only. Do not grant a benefit from a client event, client attribute, or client-reported success state.
- Verify ownership on the server with `MarketplaceService:UserOwnsGamePassAsync()` before granting or refreshing any pass benefit. Handle API errors safely: show a retry/error state and do not grant the benefit when ownership cannot be verified.
- Listen for `MarketplaceService.PromptGamePassPurchaseFinished` in a server Script, then re-check ownership before granting permanent benefits. A prompt closing or reporting success is not by itself the entitlement check.
- Handle success, cancellation, failure, already-owned states, and network/loading states.
- Avoid manipulative purchase pressure. Make benefits transparent.
- Candidate concepts only, not final products: VIP cosmetic/title, coin multiplier, extra storage/equip slots, exclusive hoverboard skin or board. Balance advantages so free players can still progress and enjoy all core zones.

### Hoverboards
- Large appealing board cards/thumbnails.
- Board stats: speed, acceleration, handling, boost.
- Owned/locked/equipped states.
- Earned-currency unlocks separated from Gamepass unlocks.
- Equip and customization actions.
- Current equipped board clearly shown.

### Inventory
- Grid/list of captured creatures and useful items.
- Search, sorting, filters, duplicate handling, capacity display.
- Clear empty state and new-item feedback.

### Collection
- Creature book with silhouettes/unknown state for undiscovered entries.
- Creature card includes name, rarity, habitat/zone, discovery state, variants, and size if implemented.
- Avoid revealing all hidden creatures before discovery unless the player chooses a guide view.

### Skills
- Harpoon, Capture Net, Abyss Trap, Sonar, Shockwave, and late-game Abyssal Core.
- Explain function, unlock requirement, cooldown, and equipped/owned state.
- Use preview animation or icon where useful.

### Zones / Worlds
- Each world has unique image/art, name, short identity, progress, unlock requirement, and enter/teleport button.
- Display six world gates, not diving equipment or underwater dive timers.
- Locked state is clear and fair.

### Quests
- Daily and milestone objectives, progress bars, claim states, rewards.
- Clear reset timing from trusted server time; never show fake countdowns.

### Settings
- Audio, effects, camera, control hints, accessibility, and privacy options where applicable.

## Responsive behavior

### Tablet
- Narrower rail and panel widths.
- Keep major touch targets and text readable.
- Avoid panels overlapping world interaction hotspots.

### Mobile
- Left rail collapses to a single menu button or a compact expandable rail.
- Panel becomes a near-full-screen sheet with a clear close/back button.
- Touch targets must be comfortably sized.
- Keep Roblox thumbstick, jump, chat, and board controls usable.
- Place essential HUD elements away from notches and touch controls.
- Provide scrollable content cards; avoid tiny horizontal carousels that are difficult to use.

## Interaction rules

- Every visible button must perform a real action or have a clearly disabled state.
- Panel open/close state should be predictable and support Escape/back.
- Avoid opening multiple overlapping panels unless designed as modal subpanels.
- Preserve gameplay input when a panel is closed; block movement inputs appropriately while text fields are focused.
- Use clear success, warning, error, loading, locked, and purchase feedback states.
- Avoid UI spam: combine related messages and rate-limit repeated toasts.

## Required visual acceptance

Show actual Roblox screenshots/video of:
1. Normal gameplay with the left rail visible.
2. Shop open.
3. Gamepasses panel with real verified/placeholder clearly labeled benefits, no fake IDs/prices.
4. Hoverboards panel showing owned and locked boards.
5. Inventory and collection views.
6. Mobile layout with the rail collapsed and a panel open.
7. Walking and hoverboard gameplay with UI not obstructing character movement.

The UI milestone is not accepted from Figma/mockups alone. Show it in Roblox at desktop and mobile sizes.


### Technical references

- [Roblox client-server boundary security](https://create.roblox.com/docs/scripting/security/client-server-boundary) - validate remote arguments, context, permissions, ranges, and rate limits on the server; reject invalid or non-finite numeric values.
- [Roblox pass implementation guide](https://create.roblox.com/docs/production/monetization/passes) and [MarketplaceService reference](https://create.roblox.com/docs/reference/engine/classes/MarketplaceService) - use the official pass prompt and verify entitlement with server-side ownership checks before granting benefits.
