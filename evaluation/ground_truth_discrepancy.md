# Reference Annotation Discrepancy Log

## Status

**Open — visual adjudication required.**

## Background

The pilot COCO export contains 30 pedestrian bounding-box annotations across ten images. The supplied reference masks are being used to compare the submitted annotations with reference pedestrian instances.

During comparison, some submitted boxes did not map directly to reference-mask instances. This does not by itself prove that those submitted boxes are false positives.

## Potential causes

The project guidelines include identifiable pedestrians who are:
- partially occluded by another person or object;
- truncated by the image boundary; or
- small or distant but still identifiable.

The supplied reference masks may omit some such instances, or may follow a different inclusion policy. The mask files alone do not establish why an instance is absent.

## Required adjudication procedure

For each unmatched submitted box:

1. Open the original image at full resolution.
2. Inspect the full scene and the candidate crop.
3. Determine whether the visible evidence supports a pedestrian label.
4. Check whether another submitted box already represents the same person.
5. Compare the candidate with the supplied mask.
6. Assign one outcome:
   - `valid_reference_omission`
   - `duplicate_annotation`
   - `incorrect_class`
   - `insufficient_visual_evidence`
   - `uncertain_escalate`
7. Record the image filename, annotation ID, decision, rationale and reviewer.
8. Only after adjudication, build the evaluation reference set and calculate metrics.

## Metric reporting policy

Do not report raw unmatched counts as false positives until all unmatched predictions have been adjudicated. Do not report final precision, recall, F1-score or mean IoU against a reference set whose completeness is in question.

If additional valid pedestrians are confirmed, create an adjudicated reference record that includes them. Preserve the original supplied masks unchanged and clearly distinguish the original reference from the adjudicated evaluation reference.

## Evidence required for closure

- Original image and crop for every disputed instance.
- Overlay of submitted boxes and supplied masks.
- Decision and rationale for each disputed instance.
- Updated one-to-one matching results.
- Reproducible metric calculation and stated IoU threshold.
