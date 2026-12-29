# Project 01 — Pedestrian Object Detection

## Objective

Create image-level pedestrian bounding-box annotations using CVAT and export them in both CVAT for images 1.1 and COCO 1.0 formats.

## Pilot scope

- Dataset: selected Penn-Fudan Pedestrian images
- Images: 10
- Label: `pedestrian`
- Annotation geometry: axis-aligned bounding boxes
- Submitted boxes: 30

## Workflow

1. Selected ten source images for the pilot.
2. Created a CVAT task with the `pedestrian` label.
3. Annotated identifiable pedestrians with bounding boxes.
4. Exported the task in CVAT for images 1.1 XML and COCO 1.0 JSON.
5. Compared the export structures and began image-level quality review against the supplied photographs and reference masks.

## Export validation

The COCO JSON contains 10 images and 30 annotation records. The CVAT XML contains 10 image records and 30 box records. Both exports use the `pedestrian` label.

This confirms basic structural agreement between the exports. It does not prove semantic correctness, completeness, or high localization accuracy.

## Quality assurance status

**Status: In progress — adjudication required.**

A reference-mask comparison surfaced several annotations that did not map directly to the supplied mask instances. These must not automatically be treated as annotation errors. The original photographs must be inspected to determine whether each unmatched box represents:
- a valid but occluded pedestrian;
- a pedestrian truncated by the image boundary;
- a small or distant pedestrian;
- a duplicate annotation; or
- a non-pedestrian / incorrectly classified object.

The reference masks may not be exhaustive under this project's annotation policy. The discrepancy log records the issue and the required adjudication process.

## Metrics

No final precision, recall, F1-score or mean IoU is reported here. Those metrics require a documented one-to-one matching method, a defined IoU threshold, and an adjudicated reference set. Raw agreement with an incomplete reference set must not be presented as definitive annotation accuracy.

## Deliverables

- `annotations/cvat_annotations.xml`
- `annotations/instances_default.json`

## Next steps

1. Visually adjudicate every unmatched prediction.
2. Check matched boxes for duplicates and boundary quality.
3. Record decisions and rationale.
4. Recalculate metrics against the adjudicated reference.
5. Publish visual evidence and a final QA report.
