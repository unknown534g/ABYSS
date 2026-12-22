# UI & Visual Design — The 2.5D Detective Toybox

## Visual north star
A miniature detective office made from beautiful objects, paper, painted wood, glass and character pieces. It should feel like a premium illustrated puzzle app with gentle 3D depth, not a flat admin dashboard and not a walkable simulator.

## 2.5D implementation
- Main office: a fixed, carefully composed miniature diorama inside the UI.
- Use Roblox ViewportFrames for selected 3D assets: office miniature, coworker portraits, evidence props and cosmetic previews.
- Normal ScreenGui panels sit above/around the diorama: dossiers, cards, navigation, status and controls.
- Give depth through overlapping layers, paper edges, soft UI shadows, restrained parallax, idle character movement and subtle prop motion.
- No walkable office, locomotion, large 3D map or free camera in the MVP.
- ViewportFrames render 3D models inside 2D UI, but have limitations such as no normal shadows or post-processing. Design lighting and materials for those constraints. Official reference: https://create.roblox.com/docs/ui/viewport-frames

## Art direction
- Soft-edged, toybox / miniature-diorama style.
- Strong coworker and object silhouettes; expressive faces and slightly exaggerated proportions.
- Tactile materials: painted wood, paper, enamel, fabric and translucent glass.
- Whimsy must never reduce text readability.
- Avoid default Roblox menus, generic flat cards and placeholder panels.

## Palette
Starting palette; test contrast before implementation:
- Ink Navy: `#263247`
- Warm Paper: `#FFF4DE`
- Coral: `#F07864`
- Teal: `#43B5A6`
- Mustard: `#E8B653`
- Periwinkle: `#8889C7`
- Sky: `#A9D1E7`
- Soft Leaf: `#9DBB88`

Use dark ink for primary text. Never communicate a state by color alone.

## Core components
- Dossier card: title, one-line context, status and one clear action.
- Evidence card: object thumbnail, source, discovered observation and pin state.
- Coworker card: portrait, name, role, personality and exact contribution.
- Chunky rounded button with visible idle, hover, pressed, disabled and focus states.
- Case stamp: simple, tasteful mark used for casebook completion.
- Agency identity tile: title, emblem, accent, staff and selected office look.

## Main screens
1. Agency Home: office diorama, current case, one primary "Continue Case" / "Open Case" action, compact navigation.
2. Case Briefing: dossier cover, short objective, case length estimate and start button.
3. Investigation Desk: scene/object inspector, clue notebook and progress.
4. Evidence Inspector: optional 3D object in ViewportFrame with accessible text description.
5. Evidence Board: clear clue cards and connectors; tap-to-connect alternative for touch.
6. Deduction: one clear question at a time with large answer choices.
7. Resolution: concise solution explanation and casebook stamp.
8. Recruit Board: coworker portraits, personality, role, exact contribution and earned hire cost.
9. My Agency: office theme, furniture, staff assignment and previews.
10. Agency Card / Casebook: profile, rank, coworkers, solved cases and mementos.
11. Optional cosmetic shop: previews, exact contents and price; hidden until shop is approved.
12. Settings: sound, reduced motion, accessibility and visitor privacy.

## Simplicity rules
- One primary action per screen.
- No more than three prominent choices in the first session.
- Keep secondary systems behind clear navigation, not on the first screen.
- Avoid dense dashboards, overlapping popups, tiny labels and too many currencies.
- Do not make every object animate simultaneously.
- The game should teach itself through the first action, not a multi-page tutorial.

## Motion and audio
- Short dossier open, clue pin, evidence connector snap and stamp press.
- Motion communicates cause/effect and never blocks input.
- Reduced-motion option; avoid flashing, excessive particles and forced long reveals.
- Use original or properly licensed audio; provide mute and volume controls.

## Responsive behavior
- Desktop: office composition with side navigation and evidence panel.
- Phone: vertical stack; primary clue and action remain visible.
- Tablet: intermediate split layout.
- Use scalable sizing, safe areas and layouts that adapt to input method.
- Every drag action also has a tap-based alternative.
- Follow Roblox adaptive UI guidance: https://create.roblox.com/docs/production/publishing/adaptive-design

## Performance
Use only a small number of active ViewportFrames. Pause offscreen idle animations. Reuse simple geometry/materials. Test on lower-end mobile hardware and offer low-effects mode.
