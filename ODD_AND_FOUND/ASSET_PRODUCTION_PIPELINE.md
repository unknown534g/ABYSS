# Illustrated Asset Production Pipeline

Status: Production brief for future case and agency content. No new Roblox assets have been generated or uploaded by this document.

## Visual source of truth

Follow UI_VISUAL_DESIGN.md and the selected Warm Toybox Detective direction:
- Deep Walnut #39291F
- Roasted Brown #573B2B
- Warm Paper #F4E6CC
- Aged Paper #DCC8A5
- Brass Gold #C69A50
- Amber Light #E7B96F
- Muted Sage #87947A
- Dusty Teal #668C88
- Ink #302820
- Cream #FFF8EB

The target for character and evidence art is hand-drawn, 2D storybook illustration with clean readable silhouettes, warm painterly shading and subtle paper texture. Character art is NOT Roblox-avatar art. Do not create R6/R15 characters, blocky Roblox people, 3D character renders, photorealistic people, anime or plastic toy figures.

The office and case screens may use layered 2D illustration. Existing working UI assets should be reused where appropriate; do not regenerate base panels, buttons, frames or navigation unless a specific gap is identified.

## Asset workflow

1. Read the active case design before generating anything.
2. Reuse the original UI reference and approved art in Completed_UI_Assets.zip as style references.
3. Generate one asset per image file. Do not request contact sheets as final game assets.
4. Keep character designs consistent across portraits, scenes and later expressions by using the approved portrait as a reference image.
5. Generate text-free art. All readable titles, labels, clues, handwriting and UI text are placed in Roblox UI by code. Do not ask the model to render important text.
6. Prefer transparent PNGs for individual characters and evidence objects. If the generator cannot create reliable transparency, use a plain clean background and remove it in an image editor; inspect every edge.
7. Keep background scenes separate from foreground props and characters.
8. Never flatten the entire interface into one screenshot. Every interactive control and evidence card must remain a functional UI component.
9. Give each file a stable name and add it to the manifest before Studio integration.
10. Check the original image, transparent edges, dimensions, readability at mobile size and consistency with the style guide before upload.

## Suggested technical export sizes

These are target working sizes, not requirements to upscale tiny art:
- Main scene backgrounds: 1600 × 900 or 1920 × 1080.
- Character portraits: 1024 × 1024, transparent PNG where possible.
- Evidence objects: 1024 × 1024, transparent PNG where possible.
- Small decorative props: 512 × 512.
- Wide case-cover art: 1600 × 900.
- Square achievement and Casebook stamps: 768 × 768.

Keep source artwork at the highest practical quality, then create optimized derivatives for Roblox. Avoid blurry enlargements.

## Case 002: The Missing Masterpiece — required pack

Directory proposal: ODD_AND_FOUND/ASSETS/CASE_002/

### Environments
- case002_bellweather_gallery_bg.png — warm illustrated gallery with the empty east-wall display as the focal point.
- case002_conservation_room_bg.png — quiet conservation room with padded rack, warm window light and organized art materials.
- case002_hallway_inset.png — small corridor vignette with a visible Conservation Room B sign.

### Characters
- case002_mira_vale_portrait.png — Mira Vale, friendly gallery curator, mature but approachable, warm ochre accent.
- case002_felix_finch_portrait.png — Felix Finch, practical gallery assistant, gentle expression, muted teal accent.
- case002_edith_rowan_portrait.png — Edith Rowan, careful conservator, calm expression, sage accent.

Each portrait is a separate 2D drawn character image with a transparent background, consistent head-and-shoulders framing, no labels and no text.

### Evidence and props
- case002_sunlit_orchard_painting.png — original fictional landscape painting, separate from its frame.
- case002_empty_gallery_frame.png — ornate empty frame matching the gallery's visual style.
- case002_window_light_chart.png — simple diagram illustration with no readable words or numbers.
- case002_conservation_slip.png — blank paper slip; text is placed by the UI.
- case002_padded_art_trolley.png — trolley with soft protective padding.
- case002_trolley_ledger.png — blank open ledger page; text is placed by the UI.
- case002_conservation_register.png — blank register page; text is placed by the UI.
- case002_gallery_label.png — blank brass-and-paper label holder; text is placed by the UI.
- case002_hallway_snapshot_frame.png — small framed photo backing; the scene image is a separate asset.
- case002_inventory_tag.png — simple blank inventory tag with string.
- case002_padded_storage_rack.png — shelf/rack with one wrapped canvas.

### Expansion support art
Only after the Case 002 pack is approved:
- one Chapter 1 case-cover template variant,
- one gallery Casebook stamp,
- one small gallery desk decoration,
- one optional framed painting office memento.

Do not generate dozens of generic items before this case is playable.

## Asset manifest requirements

Add one row per imported file:
- FileName
- IntendedUse
- PixelWidth
- PixelHeight
- Transparent
- SourceTool
- SourcePromptOrBatch
- RightsOrLicenseNote
- RobloxAssetId
- UploadedBy
- UploadDate
- VerifiedInStudio

Never invent asset IDs. A blank asset ID means not uploaded. An asset is marked VerifiedInStudio only after it has loaded in the actual game UI.

## Master prompt for Gemini image generation

Use this prompt after uploading the approved Warm Toybox Detective reference image and, when available, the approved Case 1 character art:

Create original 2D illustrated assets for a Roblox detective-agency mystery game called The Clue Bureau. Match the supplied art reference closely: warm storybook illustration, hand-drawn clean contours, painterly but readable shading, soft paper texture, warm walnut and cream atmosphere, aged brass details, amber light, restrained sage and dusty teal accents. Preserve a consistent visual language across every output.

Important character rule: people must be fully drawn 2D illustrated characters. Do not create Roblox avatars, blocky bodies, R6/R15 rigs, plastic 3D characters, photorealistic humans or anime. Do not invent a new visual style. Do not imitate any other game's copyrighted characters or UI.

For each requested asset, create one separate image file, not a contact sheet, collage, storyboard or sprite sheet. Use transparent backgrounds for individual characters and objects where supported. Keep the whole subject inside the canvas with comfortable padding. Do not add words, letters, labels, logos, signatures, watermarks or fake interface text. The game will add all text through Roblox UI.

Create the following Case 002 batch: Bellweather Gallery background; Conservation Room B background; three separate character portraits for Mira Vale, Felix Finch and Edith Rowan; The Sunlit Orchard painting as a separate object; and separate evidence illustrations for the empty frame, light chart, conservation slip, padded trolley, trolley ledger, conservation register, gallery label holder, hallway snapshot frame, inventory tag and padded storage rack.

Keep the character designs, palette, line weight, lighting, texture and proportions consistent. The gallery should feel like a charming, well-kept small museum, not a grand palace or a modern office. The conservation room should look calm and organized. The painting should be an original fictional landscape and must not contain text.

Generate in small batches. Before generating the next batch, compare the first outputs with the supplied reference and correct style drift. Return individual full-resolution image files with the exact filenames from this brief.

## Batch prompts

### Batch A — style lock and characters
Generate the three individual coworker portraits and The Sunlit Orchard painting first. Do not generate a sheet containing all characters. Use the same rendering style and framing for each portrait.

### Batch B — environments
Generate the Bellweather Gallery and Conservation Room B as separate wide backgrounds. Leave clean areas where Roblox UI cards may overlay. Do not bake in any text, labels or buttons.

### Batch C — evidence props
Generate each evidence object as a separate transparent PNG if supported. Keep each object large, centered and recognizable at small display size. Do not combine multiple records into one image.

### Batch D — QA and variants
Create only necessary corrections after reviewing the first files. Do not produce random variations just to fill the pack.

## Gemini handoff and limitations

No direct connection to the user's personal Gemini account is assumed. The prompt above is ready to paste into Gemini with the approved reference images attached. Check the account's image-generation limits and any costs before generating a batch. Do not enable billing, buy credits or connect paid services without explicit approval.

After generation, place the files in the exact directory above and update the manifest. Do not upload anything to Roblox until the user-approved art is reviewed.