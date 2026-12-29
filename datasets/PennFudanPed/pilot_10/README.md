# Penn-Fudan Pilot Subset (`pilot_10`)

Self-contained 10-image subset (`FudanPed00001.png`–`FudanPed00010.png`) used for [Project 01 — Pedestrian Object Detection](../../../project-01-object-detection/report.md).

## Contents

| Subfolder | Files | Description |
|---|---:|---|
| `PNGImages/` | 10 | Original RGB photographs (`FudanPed00001.png`–`FudanPed00010.png`) |
| `PedMasks/` | 10 | Reference instance masks (`0` = background, `1..N` = pedestrian ID, 0-based indexing) |
| `Annotation/` | 10 | Reference PASCAL Annotation v1.00 TXT files (1-based inclusive bounding boxes) |

## Relationship to Project 01

- **Supplied reference instances:** 18 pedestrians across 10 images (verified 1-to-1 between `Annotation/` and `PedMasks/`).
- **Submitted CVAT annotations:** 30 `pedestrian` bounding boxes in [`cvat_annotations.xml`](../../../project-01-object-detection/annotations/cvat_annotations.xml) and [`instances_default.json`](../../../project-01-object-detection/annotations/instances_default.json).
- **Adjudication findings (v2):** All 18 supplied instances matched (`IoU >= 0.50`, mean IoU `0.9409` vs. TXT / `0.9532` vs. masks; `0.9556` / `0.9668` excluding `FudanPed00007` `R3`'s handbag-schema mismatch). The remaining 12 submitted boxes were visually verified as valid occluded, truncated, or distant pedestrians omitted by the supplied reference. See the [discrepancy log](../../../evaluation/ground_truth_discrepancy.md) and [visual QA overlays](../../../project-01-object-detection/evidence/overlays/).

These files are identical copies of `FudanPed00001`–`FudanPed00010` in [`../full_170/`](../full_170/README.md) kept unmodified for reproducibility. Original author copyright and terms apply — see [`../full_170/readme.txt`](../full_170/readme.txt).
