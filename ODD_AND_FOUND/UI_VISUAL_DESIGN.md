# UI & Visual Design — Warm Toybox Detective

## Locked visual direction

**Selected direction: A — Warm Toybox Detective.** This is the visual source of truth for The Clue Bureau. Do not mix in the Bright Paper Pop or Modern Mystery Lab directions.

The game should feel exactly like the original selected Warm Toybox Detective reference: a beautifully crafted miniature detective office with warm walnut wood, cream dossier paper, brass details, soft amber lighting, layered elegant UI panels and a carefully composed illustrated 2D office scene with subtle layered depth. Preserve the original composition, atmosphere, visual richness and screen personality. It must not become a generic dashboard, a mobile-app layout or a conventional game-management interface.

**Tagline:** “Every clue leads somewhere.”

## Visual reference

The user selected option A from the three-theme UI comparison generated in this conversation. Treat that selected Warm Toybox Detective concept as the visual reference for the overall palette, materials, component shape, office atmosphere and screen composition.

The reference is a direction, not a pixel-perfect specification. Recreate its visual language consistently while adapting layouts for Roblox, screen sizes, accessibility and actual gameplay. Do not invent a different theme.

## Palette

Use this warm, restrained palette as the starting point. Validate contrast in-game:

- Deep Walnut: `#39291F` — main dark surfaces and framing
- Roasted Brown: `#573B2B` — panels, furniture and secondary surfaces
- Warm Paper: `#F4E6CC` — dossier surfaces and primary light panels
- Aged Paper: `#DCC8A5` — secondary paper, borders and quiet surfaces
- Brass Gold: `#C69A50` — important accents, stamps and selected states
- Amber Light: `#E7B96F` — highlights and gentle interactive feedback
- Muted Sage: `#87947A` — supportive success and calm secondary accents
- Dusty Teal: `#668C88` — limited contrast accent
- Ink: `#302820` — text on light surfaces
- Cream: `#FFF8EB` — text on dark surfaces

Use color with restraint. Keep readable contrast, and never communicate a state by color alone. Avoid neon cyan, purple-heavy gradients and saturated sticker-collage colors.

## Materials and shape language

- Painted and stained walnut wood, warm paper, linen, brass, enamel and lightly frosted glass.
- Rounded but structured panels, layered paper edges, small brass pins, stitched or embossed details used sparingly.
- Soft warm lighting and gentle shadows. Keep the screen readable and uncluttered.
- Use subtle texture only where it does not interfere with text.
- Coworkers must be memorable, hand-drawn 2D illustrated characters with clear silhouettes, expressive faces and distinct outfits. Do not use Roblox avatars, R6/R15 rigs, blocky 3D people, photorealistic people or anime.
- Evidence props should be recognizable at small sizes and look like physical objects from the same miniature world.
- Avoid horror lighting, crime-scene clichés, blood, weapons, police tape and grim realism.

## Typography

- Use a highly readable, friendly display face for screen titles and a clean sans-serif for body text and controls.
- Use consistent type scale and generous line spacing.
- Never use decorative type for clues, evidence descriptions, prices, settings or important instructions.
- Keep labels short. Make key actions readable at a glance.

## 2.5D implementation

- Main office: a fixed, carefully composed miniature diorama inside the UI.
- Build the office, coworkers, evidence and cosmetic art primarily from separate illustrated 2D image assets in ScreenGui. ViewportFrames are optional for a non-character object only when they clearly improve the experience; never use them for coworker or human character avatars.
- Normal ScreenGui panels sit above/around the diorama: dossiers, cards, navigation, status and controls.
- Give depth through overlapping layers, paper edges, soft UI shadows, restrained parallax, idle character movement and subtle prop motion.
- No walkable office, locomotion, large 3D map or free camera in the MVP.
- ViewportFrames render 3D models inside 2D UI, but have limitations such as no normal shadows or post-processing. Design lighting and materials for those constraints. Official reference: https://create.roblox.com/docs/ui/viewport-frames

## Core components

- **Dossier card:** warm paper panel, restrained border, title, one-line context, status and one clear action.
- **Evidence card:** paper-backed object thumbnail, source, discovered observation and pin state.
- **Evidence pin:** small brass pin or tab; selected state must remain clear without color alone.
- **Coworker card:** original hand-drawn 2D illustrated portrait, name, role, personality and exact contribution. Match the original reference's paper-and-walnut framing.
- **Primary button:** substantial rounded walnut or brass-accented control with visible idle, hover, pressed, disabled and focus states.
- **Secondary button:** quiet paper or dark-walnut treatment; never competes with the primary action.
- **Case stamp:** tasteful ink/brass mark used for casebook completion.
- **Agency identity tile:** title, emblem, accent, staff and selected office look.
- **Navigation:** compact and consistent, using simple recognizable icons plus labels where space allows.

## Main screens

1. **Agency Home:** miniature office diorama, current case dossier, one primary “Continue Case” / “Open Case” action and compact navigation.
2. **Case Briefing:** dossier cover, short objective, case length estimate and start button.
3. **Investigation Desk:** scene/object inspector, clue notebook and progress.
4. **Evidence Inspector:** clear illustrated object artwork with an accessible text description.
5. **Evidence Board:** clearly arranged clue cards and connectors; provide a tap-to-connect alternative for touch.
6. **Deduction:** one clear question at a time with large, readable answer choices.
7. **Resolution:** concise solution explanation and casebook stamp.
8. **Recruit Board:** coworker portraits, personality, role, exact contribution and earned hire cost.
9. **My Agency:** office theme, furniture, staff assignment and previews.
10. **Agency Card / Casebook:** profile, rank, coworkers, solved cases and mementos.
11. **Optional cosmetic shop:** previews, exact contents and price; hidden until shop is approved.
12. **Settings:** sound, reduced motion, accessibility and visitor privacy.

## Layout and hierarchy

- One primary action per screen.
- First session: no more than three prominent choices.
- Use a clear hierarchy: screen title, short context, main content, primary action.
- Keep secondary systems behind clear navigation, not on the first screen.
- Avoid dense dashboards, overlapping popups, tiny labels and too many currencies.
- Do not make every object animate simultaneously.
- The game should teach itself through the first action, not a multi-page tutorial.
- Keep important clues and controls visible without requiring precise dragging.

## Motion and audio

- Short dossier open, clue pin, evidence connector snap and stamp press.
- Motion communicates cause/effect and never blocks input.
- Reduced-motion option; avoid flashing, excessive particles and forced long reveals.
- Use original or properly licensed audio; provide mute and volume controls.
- Motion should feel gentle and tactile, not bouncy or noisy.

## Responsive behavior

- Desktop: office composition with side navigation and evidence panel.
- Phone: vertical stack; primary clue and action remain visible.
- Tablet: intermediate split layout.
- Use scalable sizing, safe areas and layouts that adapt to input method.
- Every drag action also has a tap-based alternative.
- Follow Roblox adaptive UI guidance: https://create.roblox.com/docs/production/publishing/adaptive-design

## Performance

- Use only a small number of active ViewportFrames.
- Pause offscreen idle animations.
- Reuse simple geometry/materials.
- Test on lower-end mobile hardware and offer low-effects mode.

## Acceptance checklist

- The first screen unmistakably reads as a warm miniature detective agency.
- Walnut, warm paper and brass are the dominant visual language.
- All major screens share the same component system and visual world.
- Clues and controls remain readable on desktop and mobile.
- No Bright Paper Pop or Modern Mystery Lab styling leaks into the implementation.
- The design supports a solo player and does not depend on a crowded 3D environment.## Typography

- Use a highly readable, friendly display face for screen titles and a clean sans-serif for body text and controls.
- Use consistent type scale and generous line spacing.
- Never use decorative type for clues, evidence descriptions, prices, settings or important instructions.
- Keep labels short. Make key actions readable at a glance.

## 2.5D implementation

- Main office: a fixed, carefully composed miniature diorama inside the UI.
- Build the office, coworkers, evidence and cosmetic art primarily from separate illustrated 2D image assets in ScreenGui. ViewportFrames are optional for a non-character object only when they clearly improve the experience; never use them for coworker or human character avatars.
- Normal ScreenGui panels sit above/around the diorama: dossiers, cards, navigation, status and controls.
- Give depth through overlapping layers, paper edges, soft UI shadows, restrained parallax, idle character movement and subtle prop motion.
- No walkable office, locomotion, large 3D map or free camera in the MVP.
- ViewportFrames render 3D models inside 2D UI, but have limitations such as no normal shadows or post-processing. Design lighting and materials for those constraints. Official reference: https://create.roblox.com/docs/ui/viewport-frames

## Core components

- **Dossier card:** warm paper panel, restrained border, title, one-line context, status and one clear action.
- **Evidence card:** paper-backed object thumbnail, source, discovered observation and pin state.
- **Evidence pin:** small brass pin or tab; selected state must remain clear without color alone.
- **Coworker card:** hand-drawn 2D illustrated portrait, name, role, personality and exact contribution.
- **Primary button:** substantial rounded walnut or brass-accented control with visible idle, hover, pressed, disabled and focus states.
- **Secondary button:** quiet paper or dark-walnut treatment; never competes with the primary action.
- **Case stamp:** tasteful ink/brass mark used for casebook completion.
- **Agency identity tile:** title, emblem, accent, staff and selected office look.
- **Navigation:** compact and consistent, using simple recognizable icons plus labels where space allows.

## Main screens

1. **Agency Home:** miniature office diorama, current case dossier, one primary “Continue Case” / “Open Case” action and compact navigation.
2. **Case Briefing:** dossier cover, short objective, case length estimate and start button.
3. **Investigation Desk:** scene/object inspector, clue notebook and progress.
4. **Evidence Inspector:** clear illustrated object artwork with an accessible text description.
5. **Evidence Board:** clearly arranged clue cards and connectors; provide a tap-to-connect alternative for touch.
6. **Deduction:** one clear question at a time with large, readable answer choices.
7. **Resolution:** concise solution explanation and casebook stamp.
8. **Recruit Board:** coworker portraits, personality, role, exact contribution and earned hire cost.
9. **My Agency:** office theme, furniture, staff assignment and previews.
10. **Agency Card / Casebook:** profile, rank, coworkers, solved cases and mementos.
11. **Optional cosmetic shop:** previews, exact contents and price; hidden until shop is approved.
12. **Settings:** sound, reduced motion, accessibility and visitor privacy.

## Layout and hierarchy

- One primary action per screen.
- First session: no more than three prominent choices.
- Use a clear hierarchy: screen title, short context, main content, primary action.
- Keep secondary systems behind clear navigation, not on the first screen.
- Avoid dense dashboards, overlapping popups, tiny labels and too many currencies.
- Do not make every object animate simultaneously.
- The game should teach itself through the first action, not a multi-page tutorial.
- Keep important clues and controls visible without requiring precise dragging.

## Motion and audio

- Short dossier open, clue pin, evidence connector snap and stamp press.
- Motion communicates cause/effect and never blocks input.
- Reduced-motion option; avoid flashing, excessive particles and forced long reveals.
- Use original or properly licensed audio; provide mute and volume controls.
- Motion should feel gentle and tactile, not bouncy or noisy.

## Responsive behavior

- Desktop: office composition with side navigation and evidence panel.
- Phone: vertical stack; primary clue and action remain visible.
- Tablet: intermediate split layout.
- Use scalable sizing, safe areas and layouts that adapt to input method.
- Every drag action also has a tap-based alternative.
- Follow Roblox adaptive UI guidance: https://create.roblox.com/docs/production/publishing/adaptive-design

## Performance

- Use only a small number of active ViewportFrames.
- Pause offscreen idle animations.
- Reuse simple geometry/materials.
- Test on lower-end mobile hardware and offer low-effects mode.

## Acceptance checklist

- The first screen unmistakably reads as a warm miniature detective agency.
- Walnut, warm paper and brass are the dominant visual language.
- All major screens share the same component system and visual world.
- Clues and controls remain readable on desktop and mobile.
- No Bright Paper Pop or Modern Mystery Lab styling leaks into the implementation.
- The design supports a solo player and does not depend on a crowded 3D environment.


## Non-negotiable reference fidelity

The first Warm Toybox Detective concept image is the visual target. Preserve its composition and visual personality: the office home screen, dark walnut framing, warm cream dossier panels, brass-gold actions, rich amber lighting, layered screen layouts and cinematic miniature-office backgrounds. Do not simplify this into a flat dashboard or redesign the screen structure.

**Owner-approved character art rule:** coworkers and all human characters are original drawn 2D illustrations. Do not use Roblox avatars, R6/R15 rigs, blocky or plastic 3D people, photorealistic people or anime. This rule overrides any older reference to Roblox-style avatars or 3D character portraits.

**Desktop presentation:** preserve the original wide, landscape game-screen composition. The reference is a PC Roblox game UI, not a phone app. Do not introduce mobile-first layouts, giant mobile-style cards, oversized pill buttons, bottom-tab navigation or endless vertical stacks. Responsive adaptations must retain the same visual identity.

### Image file expected in the repository

When the user adds the generated reference image, it should be placed at:

`ODD_AND_FOUND/references/warm-toybox-roblox-ui-reference.png`

Inspect that image before implementation and use it alongside this document. If the image is not present, follow this written specification and do not claim to have inspected it. The image is a visual reference, not a source of gameplay logic or exact text.
