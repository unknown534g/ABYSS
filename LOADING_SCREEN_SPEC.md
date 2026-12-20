# ABYSS Loading Screen Specification

## Goal

Create a memorable, polished, colorful loading screen that players see immediately when joining ABYSS. It should have the same broad level of playful energy, visual richness, and presentation polish that players enjoy in top Roblox simulators such as Pet Simulator 99, while remaining unmistakably original to ABYSS.

This is a quality and presentation reference only. Do not copy Pet Simulator 99's logo, exact layout, artwork, characters, icons, typography, UI assets, or other protected visual identity.

## Art direction

- Fully cartoon / stylized low-poly, colorful, friendly, and premium-looking.
- A vibrant ocean-fantasy palette: bright aqua, turquoise, coral orange, sunny yellow, lavender, pink, seafoam green, and deep blue for contrast.
- Large, clear ABYSS wordmark or logo as the focal point.
- A beautiful original illustration or carefully staged 3D scene showing a slice of the ABYSS world: a friendly original sea creature, colorful coral, islands/rock arches, bubbles, treasure-like environmental props, and optionally a hoverboard.
- Clear visual hierarchy and generous spacing. Avoid clutter and tiny unreadable details.
- Soft gradients, rounded shapes, tasteful highlights, depth, and polished shadows.
- The composition should feel alive and inviting rather than like a generic dark blue loading page.
- Keep the art consistent with the final hub and creature designs.

## Layout

1. Full-screen background scene or illustration.
2. ABYSS logo/wordmark in a prominent location.
3. Main animated visual focal point (e.g. original creature mascot gently bobbing, bubbles drifting, coral accents, or subtle parallax).
4. A wide, rounded progress bar near the lower part of the screen, with a bright fill and clear percentage or stage label.
5. Short rotating loading/status copy such as "Preparing the reef...", "Calling the crew...", or "Opening the gates..." (use original concise copy).
6. One short gameplay tip at a time, optionally rotating after a few seconds. Tips must teach real game mechanics: walkable paths, hoverboards, capturing, collection, zone gates, quests. Do not promise features before they exist.
7. Optional version/build label in small low-emphasis text.

## Motion and polish

- Use subtle TweenService animations: logo entrance, gentle mascot bob/float, moving bubbles, soft progress-fill tween, and a clean fade transition into gameplay.
- Keep animation smooth and lightweight. Avoid flashing, strobing, excessive particles, or distracting constant movement.
- Respect reduced-motion / low-performance preferences where feasible; provide a static or simplified fallback.
- Do not use copyrighted music, logos, characters, or copied UI assets.

## Loading behavior and technical requirements

- Implement the custom join loading screen using a LocalScript and ScreenGui in ReplicatedFirst so it can appear before the rest of the experience replicates. Keep ReplicatedFirst lean.
- Parent/show the custom ScreenGui before calling ReplicatedFirst:RemoveDefaultLoadingScreen(), so players never see the world pop in behind a removed default screen.
- Wait for game:IsLoaded() and the specific minimum client readiness conditions required for safe entry (e.g. essential client bootstrap and character readiness). Coordinate with the current architecture; do not invent a client-ready remote if a suitable signal already exists.
- Preload only critical assets: the loading screen's own images, essential starting HUD/menu assets, and genuinely necessary spawn-area assets. Do not preload the entire Workspace or all six worlds.
- Use ContentProvider:PreloadAsync() on a known list of essential instances and its callback to count completed asset requests. Derive displayed progress from actual completed/total requests or honest named stages. Do not fake a 0-to-100 animation unrelated to loading.
- Handle failed asset fetches: report the failure for diagnostics, continue with safe fallback assets where possible, and never wait forever for a noncritical asset.
- Never rely on ContentProvider.RequestQueueSize as the loading percentage.
- Add a bounded timeout/fallback path. If optional content is slow, do not trap players indefinitely; allow safe entry once essential systems are ready and load nonessential content afterward.
- Do not hide the screen while the player is still looking at an uninitialized world or before the client has a valid spawn/character state.
- Disconnect event connections and clean up temporary instances after the transition.
- Prevent duplicate loading screens on respawn. The loading screen is for joining, not every character respawn.
- Ensure it works on desktop, tablet, and mobile, with different aspect ratios and safe areas.
- Keep input usable and text readable at small resolutions.
- Use only original or properly licensed assets. Do not upload assets without the owner's explicit approval.

## Testing

Test in actual Roblox Studio Play sessions:
- First join with a cold client/cache.
- Rejoin with a warm cache.
- Slow/failed optional asset request.
- Delayed character appearance or delayed client bootstrap.
- Respawn after the loading screen has disappeared.
- Desktop 16:9, narrow mobile portrait, and tablet layout.
- Verify that the loading screen never gets stuck and does not reveal the map before it is ready.
- Capture screenshots/video of the opening screen and the fade into the hub.

## Acceptance criteria

The loading screen is complete only when:
- It appears immediately on joining and replaces the default screen cleanly.
- It looks like a premium, colorful ABYSS cartoon experience, not a generic placeholder.
- The visual assets are original and match the game's art direction.
- The animation is smooth but lightweight.
- The progress indicator reflects real essential-asset loading or honest named stages.
- It exits only when minimum game readiness is reached, with a safe timeout/fallback for nonessential failures.
- It behaves correctly on desktop and mobile.
- It has been observed in a real Roblox Play session and tested for cold and warm joins.
