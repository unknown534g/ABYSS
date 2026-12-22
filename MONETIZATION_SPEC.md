# QuipClub — Ethical Monetization Specification

## Current status
**No monetization in the MVP.** The home/lobby/party flow, full Guess My Answer loop, standard results, and a useful variety of curated prompts must work without spending Robux.

## Commercial goal
Build sustainable revenue from optional value that players understand and genuinely want. Do not manufacture frustration or create pressure to purchase. Long-term trust and a fun free experience are the foundation.

## Never implement
- Artificial result delays followed by a Robux "skip wait" button.
- Any 20-minute artificial wait to reveal a completed quiz result.
- Paid access to a player's basic result or score.
- Paid answer hints, extra votes, score multipliers, or competitive advantages.
- Pay-to-win mechanics.
- Paid loot boxes or other paid random rewards.
- Fake discounts, fake scarcity, false countdown timers, urgency, guilt, or repeated purchase prompts.
- Purchase messaging that pressures minors or implies social status/friendship depends on buying.
- Any purchase that is unclear about price, contents, duration, or renewal.

## Potential post-MVP products
All products must have fixed, clearly described contents and a preview:
1. **UI theme packs:** alternative color palettes and card treatments.
2. **Profile cosmetics:** card frames, badges, title styles, sticker/reaction sets.
3. **Reveal cosmetics:** optional reveal transitions and visual effects that do not alter timing or scoring.
4. **Sound packs:** optional licensed audio themes; mute remains available.
5. **Question packs:** fixed, previewable themed packs, while maintaining a generous and varied free core pack.
6. **Supporter bundle:** one-time cosmetic bundle with a clear itemized list.

No product is approved for implementation or sale by this document. This is a future design shortlist only.

## Purchase UX requirements
- Show exact price and complete contents before prompting.
- Use neutral, factual labels such as "View item" or "See price".
- Purchase must be a deliberate player action.
- Declining or closing must return the player to the exact game state.
- Never interrupt an active answer or result reveal with an unsolicited purchase prompt.
- No pressure-based timer, false "limited offer", or fake countdown.
- Do not use paid random item mechanics in the MVP. If ever considered, review the current Roblox paid random items policy, eligibility handling, and all regional requirements first.

## Roblox implementation requirements (only after approval)
- Use the appropriate official Roblox product type for the item: a pass for a one-time permanent unlock or a Developer Product for a repeatable purchase where appropriate.
- Use official receipt processing for Developer Products and validate purchases server-side.
- Never trust client-side purchase success or grant ownership from a client message.
- Check current Roblox policy and APIs at implementation time.
- Do not configure products, set prices, publish, or spend Robux without explicit owner approval.

## Research and policy sources
- QuipClub game psychology: `GAME_PSYCHOLOGY_RESEARCH.md`
- Roblox Monetization guidelines: https://create.roblox.com/docs/production/monetization
- Roblox Developer Products: https://create.roblox.com/docs/production/monetization/developer-products
- Roblox Passes: https://create.roblox.com/docs/production/monetization/passes
- Roblox paid random items: https://create.roblox.com/docs/production/monetization/paid-random-items
