# Pedestrian Image Annotation Guidelines — Version 1.1

## 1. Scope

Annotate pedestrians in still images using the single class `pedestrian`. The pilot uses axis-aligned bounding boxes. These rules are project rules for this portfolio exercise and should be adapted whenever a client supplies task-specific instructions.

## 2. Inclusion & exclusion rules

### Include as `pedestrian`
- Any person whose visible evidence is sufficient to reliably identify them as a pedestrian.
- Partially occluded pedestrians when the visible portion supports reliable identification.
- Pedestrians truncated by an image boundary (annotate the visible portion only).
- Small or distant pedestrians **only when clearly identifiable** and above the project minimum-size threshold (recommended default for this pilot: **height ≥ 40 px**; note that the smallest supplied Penn-Fudan pilot reference is `FudanPed00007.png` `R3` at `84 px`, and `P#19` is `64 px`).

### Exclude from `pedestrian`
- **Active cyclists / riders** (people riding bicycles, scooters, or motorcycles) unless a separate `cyclist`/`rider` class or inclusive spec is requested.
- **Ambiguous background shapes**, statues, posters, reflections, or other human-shaped objects lacking clear visual evidence.
- **Distant crowds below the minimum-size threshold** (unless the client requests an explicit `crowd` / `ignore` region).

### People near parked bicycles (edge case)
- A person **actively riding** a bicycle → exclude from `pedestrian`.
- A person **standing, walking, or approaching a parked bicycle** without riding it → treat as `pedestrian` unless the project spec explicitly defines a separate `cyclist` / `bike_user` rule.
- When no lead clarification exists, document the assumption consistently across the batch and flag the case for review (see Section 8).

## 3. Bounding-box geometry & accessories

- Draw a tight, axis-aligned box around the visible extent of the pedestrian.
- **Close-carried / worn accessories (consistency rule):** Tightly worn or held items — backpacks, purses, handbags, shopping bags, and briefcases — are **included** inside the `pedestrian` box (and polygon mask in Project 02) to match the supplied Penn-Fudan reference mask convention. *If a client schema defines separate classes (e.g., COCO `backpack`, `handbag`, `suitcase`) or requests strict body-only masks (pose/re-ID), follow the client schema instead.*
- **Protruding / detached items:** Exclude open umbrellas, bicycles, strollers, rolling luggage on extended handles, and long poles from the `pedestrian` box so geometry stays tight and detector localization is not skewed.
- Do **not** include an occluder's body or unnecessary background.
- For image-boundary truncation, let the box meet the exact image boundary where the person is cut off (`0` or `width` / `height`).
- Do not extrapolate hidden areas based on assumptions about the person's full body.
- Avoid duplicate boxes for the same person.

## 4. Occlusion, truncation, and overlap

- Annotate separately identifiable people separately, even when heavily overlapping (for example, `FudanPed00003.png`).
- **Verify horizontal/vertical boundaries individually** for each overlapping person — trace limbs, shoulders, hair, bags, and shoes carefully so neighboring boxes do not swap or merge extents.
- Set CVAT's `occluded` attribute to `true` when another person or object blocks part of the pedestrian (note: do not confuse image-edge truncation with occlusion unless the project uses a single flag for both).
- If a person is too heavily obscured to identify confidently, flag the case for review rather than guessing.
- Apply the same visibility and identification standard across all images.

## 5. Classification

Use only the `pedestrian` label in this pilot. Do not label background objects, statues, posters, cyclists, or reflections as `pedestrian`.

## 6. Quality checks before submission

For every image:
1. Review the entire frame, including left/right edges and distant regions.
2. Check for missed eligible pedestrians (above the minimum-height threshold).
3. Check for duplicate boxes.
4. Check heavily overlapping clusters **person by person** so box edges belong strictly to the intended individual.
5. Check that each box encloses the visible person (plus close-carried bags per Section 3) tightly without excessive slack.
6. Confirm class label and `occluded` / truncation flags.
7. Save, export, and verify XML/JSON structural parity before reporting metrics.

## 7. Disagreement with reference annotations

Reference masks are comparison data, not automatic authority. If a visible, identifiable pedestrian is absent from the supplied mask:
1. Preserve the candidate annotation pending review.
2. Capture the original image and relevant crop/overlay.
3. Record why the person meets the project inclusion rule.
4. Mark the reference as potentially incomplete for that instance.
5. Adjudicate the case before computing final metrics.

Never delete a valid annotation solely to force agreement with a potentially incomplete reference.

## 8. Escalation & ambiguous-case protocol

When an edge case is not covered by the guidelines (such as people interacting with parked bikes in `FudanPed00009.png`):
1. Record the image filename, approximate location, and ambiguity type.
2. Tag or log the case as `uncertain_escalate` for the project lead or QA reviewer.
3. If no lead is available before submission, apply one consistent conservative assumption across the entire batch and **document that assumption explicitly** in the QA log and report.

## Changelog

- **v1.1 (2026-12-29):** Added explicit rules for close-carried accessories vs. protruding items (matching Penn-Fudan mask convention), cyclists vs. pedestrians near parked bikes, a recommended minimum-height threshold (`40 px`), occlusion boundary verification (`FudanPed00003.png` lesson), and the `uncertain_escalate` protocol (`FudanPed00009.png` lesson).
- **v1.0 (2026-12-28):** Initial pedestrian bounding-box pilot guidelines.
