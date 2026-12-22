# QuipClub — UI Design System

## Quality target
A polished, modern social party app inside Roblox: expressive, confident, warm, playful, and readable. Every screen should look intentionally art-directed. Do not ship a default Roblox menu, a generic admin dashboard, or a stack of unstyled Frames.

The UI is the entire game. There is no 3D lobby to hide behind.

## Brand direction
**Brand traits:** playful, social, punchy, welcoming, slightly cheeky, not childish and not corporate.

**Visual concept:** a "party desk" made from layered cards, sticker-like accents, clear typography, and lively but controlled color. The interface should feel tactile and responsive without imitating a specific existing app or game.

### Working palette
Use these as design tokens and tune them by visual testing:
- Ink / deepest background: `#17172A`
- Deep violet surface: `#252344`
- Primary violet: `#8B74FF`
- Bright blue: `#69C5FF`
- Coral: `#FF788B`
- Mint: `#62DDB8`
- Warm yellow: `#FFD36E`
- Main text on dark: `#F8F7FF`
- Muted text on dark: `#B7B4CD`
- Light card: `#F7F5FF`
- Dark text on light: `#24223A`

Use dark inky backgrounds with bright accents and occasional light cards for variety. Do not use every accent on every screen. Keep contrast strong.

## Typography
- Use a compact, expressive display face for headings when a Roblox-supported font is available.
- Use a clean, highly readable body face for prompts, labels, and instructions.
- Establish three clear levels: hero/title, section/round heading, body/metadata.
- Use `UITextSizeConstraint` with `TextScaled` only when needed; avoid uncontrolled text scaling.
- Keep prompt copy short and use generous line spacing.
- Avoid all-caps paragraphs. Reserve uppercase for tiny tags or short labels.

## Component language
Build reusable UI components:
- Primary / secondary / quiet buttons.
- Mode cards.
- Answer choice cards.
- Player avatar cards.
- Status pill / phase badge.
- Countdown indicator.
- Round progress dots or segmented bar.
- Modal / confirmation sheet.
- Toast / inline status.
- Loading / empty / error states.
- Results / score card.
- Tooltip / help card.

Each interactive component must have:
- Default state.
- Hover state (where supported).
- Pressed state.
- Selected state.
- Disabled state.
- Keyboard/gamepad focus state.
- Loading state when action is asynchronous.

Use consistent corner radii, stroke weights, and spacing. Keep shadows subtle; avoid excessive gradients, glow, bevels, and heavy outlines.

## Screen architecture

### 1. Home
- Persistent brand mark and player profile area.
- Large, clear hero copy: "Your group chat, but playable."
- Primary CTA: Start a Party.
- Secondary CTA: Join / Quick Play.
- A clear featured mode card for Guess My Answer.
- Smaller mode cards for future modes, clearly marked unavailable until implemented.
- Small social context showing current server party or number of players waiting, only when real.
- No fake friend list, fake online counts, or placeholder leaderboards.

### 2. Party lobby
- Party title and short rules.
- Player roster with avatar thumbnails and ready status.
- Host badge.
- Mode and pack selection.
- Round-count settings.
- Ready state and clear Start button for host.
- Empty slots represented cleanly, not by dummy names.
- Invite button only when a real supported invite action is wired.

### 3. Round / gameplay
- Compact phase badge and round progress.
- Clear Spotlight/player identity.
- One main question card, not several competing panels.
- Four large answer cards for Guess My Answer.
- Countdown/progress indicator with textual status.
- Waiting state for players who have submitted.
- Do not display another player's private answer before reveal.
- Make the selected answer state unmistakable.

### 4. Reveal
- Strong focal reveal of the Spotlight answer.
- Predictions appear together with player avatars/names.
- Correct predictions are highlighted clearly but kindly.
- Show score changes with short explanations.
- Use a short transition, then let players continue quickly.

### 5. Session results
- Session winner / top score, with no negative "loser" messaging.
- Player score table with clear points and small recap.
- Fun group highlights only when based on real session events.
- Replay / return to lobby actions.

### 6. Settings
- Music/SFX toggle only if audio exists.
- Reduced motion toggle.
- UI scale option if useful.
- Clear controls/help.

## Layout and responsiveness
- Design for a 16:9 desktop first, then verify narrow mobile portrait and landscape.
- Use `UIListLayout`, `UIGridLayout`, `UIPadding`, `UIAspectRatioConstraint`, `UISizeConstraint`, and `UIScale` intentionally.
- Use anchors and scale-based sizing for major composition; avoid a fixed-pixel-only layout.
- Use `GuiService:GetGuiInset()` / safe-area awareness for top bars.
- On small screens, stack columns into one column and keep the main action reachable by thumb.
- Keep answer cards large enough for touch and separate enough to prevent accidental taps.
- Avoid forcing users to scroll to the primary action.
- Test long player names, display names, and narrow viewport widths.

## Motion and feedback
- Short, purposeful transitions for screen changes, selection, lock-in, reveal, score changes, and new Spotlight.
- Use small scale/position/opacity transitions, not constant animated backgrounds.
- Do not block input during decorative transitions.
- Provide a reduced-motion mode.
- Sound is optional and must never be required to understand an action.

## Visual acceptance gate
Before calling a screen complete:
1. Capture it in Roblox Studio at desktop resolution.
2. Capture it in a narrow mobile viewport.
3. Check text overflow, alignment, spacing, hierarchy, color contrast, and safe areas.
4. Test focus, press, selection, disabled, and loading states.
5. Remove placeholder labels, dummy avatars, fake stats, and unconnected controls.
6. Ask for review only after a coherent screen exists, not for every tiny detail.
