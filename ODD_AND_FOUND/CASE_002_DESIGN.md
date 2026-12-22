# Case 002 — The Missing Masterpiece

Status: Authored design, not yet integrated or tested in Roblox.

## Case identity

- CaseId: CASE_002
- CaseVersion: 1
- Chapter: Chapter 1 — Curious Beginnings
- Title: The Missing Masterpiece
- Setting: The fictional Bellweather Gallery
- Target playtime: 8–12 minutes
- Difficulty: Medium
- Main mechanics: timeline reconstruction, document matching and location deduction
- Tone: warm, curious and lightly funny
- Theme: a painting is absent from its scheduled exhibition spot, but has been safely moved for conservation.

## Player-facing hook

The Bellweather Gallery is ready for its new exhibition, but the painting The Sunlit Orchard is missing from its wall. The gallery label still says it belongs there. Find out where it went and why the records disagree.

This is not a theft story. No one is a villain. The puzzle is about a sensible safety decision, an outdated display label and a paper trail that the team did not finish updating.

## Canonical solution

The conservator, Edith Rowan, noticed that direct afternoon sunlight would fall across the painting's wall and asked for it to be moved before the light reached it. Gallery assistant Felix Finch carefully moved the wrapped painting on a padded trolley into Conservation Room B and signed it into the room register. The exhibition label in the gallery was not updated, so the empty wall looked like a mystery.

The painting is safe in Conservation Room B. Felix carried out the move; Edith requested it; the gallery label remained outdated.

## Characters

### Mira Vale — Gallery Curator
- Personality: welcoming, organized, currently juggling the exhibition schedule.
- Knows: the original display plan and the label was printed before the conservation request.
- Dialogue role: explains the intended gallery layout and helps players compare the plan with the current room.

### Felix Finch — Gallery Assistant
- Personality: practical, kind, slightly forgetful about paperwork after busy tasks.
- Knows: he moved one wrapped canvas using the padded trolley and signed it into the conservation room.
- Dialogue role: confirms the physical transfer when the timeline and register are examined.

### Edith Rowan — Conservator
- Personality: careful, patient and precise.
- Knows: the window light chart showed a risk to the painting's pigments; she requested temporary storage before noon.
- Dialogue role: explains the conservation reason and the safe storage location.

Do not present any character as suspicious or guilty. Their statements are partial perspectives, not deception.

## Nine evidence records

### E01 — Opening Gallery Photograph
A clear morning photograph shows The Sunlit Orchard hanging on the east gallery wall at 9:05 AM.
- Proves: the painting was originally displayed in the gallery.
- Interaction: inspect the timestamp and identify the painting.

### E02 — Exhibition Wall Plan
The printed layout assigns The Sunlit Orchard to the east wall.
- Proves: the printed plan and gallery label refer to the original location, not necessarily the current location.
- Interaction: compare the painting title and location.

### E03 — Window Light Chart
A simple illustrated chart shows a band of direct sunlight crossing the east wall between 12:00 PM and 2:00 PM.
- Proves: the display position needed temporary protection before midday.
- Interaction: match the east-wall diagram with the light window.

### E04 — Conservation Request
A signed note from Edith at 10:15 AM requests that The Sunlit Orchard be moved to Conservation Room B before noon.
- Proves: the move was requested for conservation, not because the painting vanished unexpectedly.
- Interaction: read the request time, painting name and destination.

### E05 — Padded Trolley Checkout
The gallery equipment ledger shows Felix checked out the padded art trolley at 10:32 AM.
- Proves: Felix had the correct equipment during the relevant time window.
- Interaction: match the staff name and checkout time.

### E06 — Conservation Room Register
The room register records The Sunlit Orchard arriving in Conservation Room B at 10:48 AM, signed by Felix.
- Proves: the painting arrived at the intended safe location.
- Interaction: compare the title, room and time against E04 and E05.

### E07 — Gallery Display Label
The label remaining beneath the empty wall still lists The Sunlit Orchard as an East Gallery display.
- Proves: the public-facing label was not updated after the move.
- Interaction: compare the label's location with the conservation register.

### E08 — Hallway Trolley Snapshot
A hallway photograph at 10:41 AM shows a wrapped rectangular canvas on the padded trolley beside the sign for Conservation Room B. Do not show the painting's full identity in this image.
- Proves: the trolley moved toward the correct room during the recorded window.
- Interaction: inspect the room sign and trolley contents.

### E09 — Conservation Storage Checklist
The room checklist records one wrapped canvas with the matching inventory tag stored safely on the padded rack.
- Proves: the painting is still present and properly stored.
- Interaction: match the inventory tag with the title on E06.

## Deduction sequence

Ask one question at a time. Every answer is reasoned from the evidence and can be retried.

### Q1 — Was the painting displayed earlier that morning?
Accepted answer ID: DISPLAYED_AT_OPENING
- Correct: Yes. E01 shows it on the east wall at 9:05 AM, matching E02.
- Neutral hint: Compare the painting name and timestamp in the photo with the wall plan.

### Q2 — Why did the team need to move it?
Accepted answer ID: SUNLIGHT_PROTECTION
- Correct: Direct sunlight would cross the east wall around midday, and Edith requested temporary conservation storage before noon.
- Required evidence: E03 and E04.
- Neutral hint: Compare the light chart with the time and reason on the conservation request.

### Q3 — Where is the painting now, and who moved it?
Accepted answer ID: CONSERVATION_ROOM_B_FELIX
- Correct: It is in Conservation Room B. Felix moved it on the padded trolley and signed it into the register.
- Required evidence: E05, E06, E08 and E09.
- Neutral hint: Follow the trolley checkout, hallway image and signed room register.

### Q4 — Why did the gallery look as though the painting was missing?
Accepted answer ID: OUTDATED_GALLERY_LABEL
- Correct: The wall label still showed the original display location after the painting had been moved.
- Required evidence: E02, E06 and E07.
- Neutral hint: The display label describes the planned location. Check whether it was updated after the register entry.

## Full reveal

The painting was never lost. Edith saw that the east wall would receive direct sunlight and asked for the artwork to be moved to Conservation Room B. Felix checked out the padded trolley, carried the wrapped painting along the corridor and signed it into the room register. The team moved quickly to protect the artwork, but nobody replaced the old gallery label. The empty wall and outdated label made a safe, documented move look like a mystery.

The solution should recap the evidence in chronological order and show the final stored painting illustration. Do not reveal the solution before the player finishes the deduction sequence.

## Rewards

Suggested initial balance for playtesting, not final economy values:
- First completion: 150 Case Credits.
- Agency Reputation: 100.
- Casebook stamp: The Sunlit Orchard.
- Optional observation bonus: 25 Case Credits for finding the matching inventory tag without a hint.

Tune rewards against Case 1 and the current economy configuration. Never grant a second first-clear reward on replay.

## Visual and interaction requirements

- Use the locked Warm Toybox Detective visual language: warm walnut, cream paper, brass, amber light and illustrated storybook art.
- All character art must be drawn 2D illustration. No Roblox avatars, R6/R15 rigs, blocky 3D people, photorealistic humans or anime.
- Reuse the current dossier, evidence-card, button and navigation components.
- Provide a new illustrated gallery scene and a smaller Conservation Room B scene or inset.
- Evidence is readable at phone size. Important information must not depend only on tiny text or color.
- No arbitrary timed action, forced countdown, paywall or paid hint.
- Players can revisit all collected records and retry every deduction without losing progress.

## QA acceptance

Before enabling the case:
1. Verify all nine records are discoverable and their text matches this specification.
2. Verify each deduction has a complete evidence path.
3. Verify wrong answers give a neutral useful hint and do not remove clues or rewards.
4. Verify the final reveal matches the canonical solution exactly.
5. Verify the first-clear reward is idempotent and replay-safe.
6. Verify progress persists across leaving and rejoining in a test DataStore environment.
7. Test desktop and phone layouts.
8. Check every character line for consistency; none should imply theft or deliberate wrongdoing.
9. Add the case module to the registry and confirm the case list discovers it without a UI rewrite.