# Pedestrian Image Annotation Guidelines — Version 1.0

## 1. Scope

Annotate pedestrians in still images using the single class `pedestrian`. The pilot uses axis-aligned bounding boxes. These rules are project rules for this portfolio exercise and should be adapted if a client supplies different instructions.

## 2. Inclusion rules

- Annotate a person when the visible evidence is sufficient to identify them as a pedestrian.
- Annotate a partially occluded pedestrian when the visible portion is sufficient for reliable identification.
- Annotate a pedestrian truncated by an image boundary, using the visible portion only.
- Annotate small or distant pedestrians when they remain identifiable.
- Do not infer a pedestrian from an ambiguous shape.

## 3. Bounding-box geometry

- Draw a tight, axis-aligned box around the visible extent of the pedestrian.
- Include visible body parts; do not include the occluder's body or unnecessary background.
- For image-boundary truncation, let the box meet the image boundary where the person is cut off.
- Do not extend a box into hidden areas based on assumptions about the person's full body.
- Avoid duplicate boxes for the same person.

## 4. Occlusion and overlap

- Annotate separately identifiable people separately, even when they overlap.
- Do not merge two people into one box.
- If a person is too heavily obscured to identify confidently, flag the case for review rather than guessing.
- Apply the same visibility and identification standard across all images.

## 5. Classification

Use only the `pedestrian` label in this pilot. Do not label background objects, statues, posters or other human-shaped objects as pedestrians without sufficient evidence that they are people.

## 6. Quality checks before submission

For every image:
1. Review the entire frame, including edges and distant regions.
2. Check for missed eligible pedestrians.
3. Check for duplicate boxes.
4. Check that each box encloses the visible person tightly.
5. Check that no box includes a neighboring person or excessive background.
6. Confirm the class label.
7. Save and verify the export.

## 7. Disagreement with reference annotations

Reference masks are comparison data, not automatic authority. If a visible, identifiable pedestrian is absent from the supplied mask:
1. Preserve the candidate annotation pending review.
2. Capture the original image and relevant crop.
3. Record why the person meets the project inclusion rule.
4. Mark the reference as potentially incomplete for that instance.
5. Have the case adjudicated before computing final metrics.

Never delete a valid annotation solely to force agreement with a potentially incomplete reference.
