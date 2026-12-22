# Economy & Monetization — Identity First, Fair Play Always

## Commercial principle
Revenue should come from self-expression and clearly described optional story content. Players buy an item because it looks excellent or matches their taste, not because the game made the free experience frustrating.

## Free core
Always free:
- Complete starter case and all essential clues.
- Basic solo play and co-op access.
- Deduction and solution explanations.
- A meaningful selection of earnable coworkers and their roles.
- Some earnable office themes, furniture and identity items.
- Regular free cases.
- Progress saving and a basic Agency Card.

Never make paying players better at solving cases.

## Earned economy
Use one soft currency: **Case Credits**.
- Earn from first completion, optional observation goals, fair replay rewards and achievements.
- Spend on recruit candidates, office furniture and standard cosmetic choices.
- Display the exact reward and exact cost.
- Do not sell Case Credits for Robux in the MVP.
- Do not create multiple confusing currencies.
- No rent, salary, upkeep, staff energy or decay while offline.

**Agency Reputation** is progression, not currency. It unlocks free agency features, more staff capacity, office areas and identity options.

## Optional paid catalog, after product-market validation
1. **Signature Office Sets:** fixed decor collections with a clear visual theme.
2. **Coworker Wardrobes:** outfits, portrait frames, desk poses and idle animations. Cosmetic only.
3. **Dossier Styles:** file covers, clue-card frames, stamps and typography.
4. **Evidence Board Looks:** cork, blueprint, scrapbook and glass styles. No extra clue slots or hints.
5. **Agency Identity Sets:** profile frames, titles, signature stamps and intro cards.
6. **Desk Mascots:** decorative mini companions.
7. **Curated Case Expansions:** fixed story episodes with a preview of titles and included content. The free game remains complete and receives free cases.
8. **Supporter Collection:** one-time, itemized cosmetic bundle.

## Never implement
- Paid random recruitment, loot boxes, spins, mystery crates or gambling mechanics.
- Paid clues, hints, answer checks, retries or deduction bonuses.
- Pay-to-win, score multipliers, staff power or premium-only essential evidence.
- Artificial waiting periods or a Robux prompt to skip one.
- Fake discounts, fake countdowns, false scarcity, guilt or repeated purchase prompts.
- Social pressure implying players are less respected if they do not buy.
- Purchase interruptions during an investigation or reveal.
- Unclear prices, undisclosed renewals or confusing currency conversions.

## Purchase UX
- Preview the actual item/content before prompting.
- Show exact current price, full contents and whether it is permanent or time-limited.
- Purchase only after a deliberate player action.
- Closing/declining returns to the same state.
- Never show fabricated prices or placeholder purchase buttons.
- Display owned/equipped status.

## Roblox implementation
Use official MarketplaceService behavior and current Creator Hub documentation at implementation time. Permanent ownership and repeatable purchases need different product handling. Validate entitlements and receipt grants on the server; do not trust client success messages. All IDs stay unset placeholders until the owner creates and approves products. Do not publish, configure real products, set prices or spend Robux in this task.

## MVP boundary
Do not implement live monetization in the MVP. First prove the starter case and agency identity loop. A shop preview may be designed as a nonfunctional mockup, clearly marked as a future feature.

## Success measures
After core gameplay is enjoyable, use aggregate, privacy-respecting analytics to understand cosmetic previews and item interest. Do not optimize for compulsive play, pressure or minors' spending.
