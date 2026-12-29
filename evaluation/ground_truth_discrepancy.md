# Reference Annotation Discrepancy Log

## Status

**Closed (v2 verified, 2026-12-29) — `FudanPed00003` boundary issue remediated; guidelines bumped to v1.1.**

## Summary

The Project 01 **v2** COCO export (`instances_default.json`) and CVAT XML export (`cvat_annotations.xml`) contain **30** `pedestrian` bounding boxes across 10 images (`FudanPed00001.png`–`FudanPed00010.png`), with **0** coordinate discrepancies between exports.

The supplied Penn-Fudan reference in [`datasets/PennFudanPed/pilot_10/`](../datasets/PennFudanPed/pilot_10/README.md) contains **18** pedestrian instances (verified 1-to-1 between `Annotation/*.txt` and `PedMasks/*_mask.png`). Optimal one-to-one matching (`IoU >= 0.50`) matched all **18 / 18** supplied reference instances (`0.9409` mean IoU vs. TXT; `0.9532` mean IoU vs. PNG masks; `0.9556` / `0.9668` excluding `FudanPed00007` `R3`'s handbag-schema mismatch), leaving **12** unmatched submitted boxes for visual adjudication.

## Per-instance adjudication decisions (v2 COCO IDs)

*Note: CVAT reassigns annotation IDs on re-export; IDs below match the current v2 `instances_default.json`.*

| Image | v2 COCO ID | Occluded Flag | Assigned Outcome | Visual Rationale | Status |
|---|---:|:---:|---|---|---|
| `FudanPed00002.png` | `P#4` | `true` | `valid_reference_omission` | Distinct woman with long dark hair, backpack, jeans, and shoe walking immediately behind `R1`. | Closed |
| `FudanPed00003.png` | `P#5` | `true` | `valid_reference_omission` | Rear dark-shirt man with shoulder briefcase & trailing leg behind `R1`. **Remediated in v2** (`352.4, 143.7 – 462.3, 407.9`). | **Remediated** |
| `FudanPed00003.png` | `P#6` | `true` | `valid_reference_omission` | Middle white-shirt man with raised arm & dark trousers behind `R1`. **Remediated in v2** (`291.4, 125.0 – 409.5, 395.9`; pairwise IoU vs. `P#5` dropped `0.5639` → `0.3091`). | **Remediated** |
| `FudanPed00004.png` | `P#8` | `true` | `valid_reference_omission` | Second person in blue jeans walking behind `R1` (legs, shoes, bag edge visible; top edge raised to `y = 71.8` in v2). | Closed |
| `FudanPed00004.png` | `P#11` | `false` | `valid_reference_omission` | Truncated man in dark shirt carrying briefcase at left edge (`x = 0`). | Closed |
| `FudanPed00005.png` | `P#13` | `false` | `valid_reference_omission` | Truncated man in dark jacket/pants at left edge (`x = 0`), clearly separate from `R2`. (`occluded` set to `false` in v2; see harmonization note.) | Closed |
| `FudanPed00006.png` | `P#16` | `true` | `valid_reference_omission` | White-shirt man carrying shoulder briefcase walking behind `R1`. | Closed |
| `FudanPed00006.png` | `P#18` | `true` | `valid_reference_omission` | White-shirt man carrying shoulder briefcase walking behind `R2`. | Closed |
| `FudanPed00007.png` | `P#20` | `true` | `valid_reference_omission` | White-shirt man carrying briefcase walking behind `R2`. | Closed |
| `FudanPed00007.png` | `P#22` | `true` | `valid_reference_omission` | Small distant man in blue shirt and dark pants walking beside `R3` under archway. | Closed |
| `FudanPed00008.png` | `P#26` | `false` | `valid_reference_omission` | Truncated man in light-blue shirt and dark pants carrying dark bag at left edge (`x = 0`). | Closed |
| `FudanPed00010.png` | `P#29` | `true` | `valid_reference_omission` | Man in white shirt with shoulder bag walking directly behind `R1` (both legs/shoes visible). | Closed |

## Additional scene- & schema-level findings

1. **`FudanPed00007.png` (`P#21` / `R3`) — accessory-rule inconsistency in reference masks:** In v2, `P#21` was widened left (`316.0 → 305.6`) to include the distant woman's white shoulder bag per [Guidelines v1.1](../guidelines/annotation_guidelines.md) Section 3. Visual overlay inspection confirms Penn-Fudan's `R3` mask omitted her handbag while including carried bags on foreground instances (`FudanPed00004` `R1`, `00005` `R2`, `00007` `R1`, `00008` `R1`), explaining the raw IoU drop from `0.9156` → **`0.6914`** vs. TXT (`0.9573` → **`0.7229`** vs. Mask).
2. **`FudanPed00009.png` — cyclist vs. pedestrian ambiguity & distant background figures:** Small figures appear behind the bicycle rack — including a cyclist on the far right, people interacting with parked bikes, and a small group near the building doorway. Neither Penn-Fudan nor the pilot submission annotated them. See [`FudanPed00009_bg_zoom.png`](../project-01-object-detection/evidence/overlays/FudanPed00009_bg_zoom.png).
   - **Annotator rationale:** Without a project-specific rule or lead escalation path during the pilot, the annotator assumed cyclists and individuals appearing to use or retrieve bicycles did not belong to the `pedestrian` class.
   - **Resolution:** Updated [`guidelines/annotation_guidelines.md`](../guidelines/annotation_guidelines.md) to **v1.1** with explicit rules for (1) cyclists vs. pedestrians near parked bikes, (2) a `40 px` minimum-height threshold, (3) close-carried accessories vs. protruding items, and (4) the `uncertain_escalate` protocol.

## Totals

| Outcome | Count |
|---|---:|
| `valid_reference_omission` | 12 |
| `duplicate_annotation` | 0 |
| `incorrect_class` | 0 |
| `insufficient_visual_evidence` | 0 |
| `uncertain_escalate` | 0 |

## Visual evidence & reproducibility

- Unmodified supplied masks and TXT files: [`datasets/PennFudanPed/pilot_10/`](../datasets/PennFudanPed/pilot_10/README.md) and [`datasets/PennFudanPed/full_170/`](../datasets/PennFudanPed/full_170/README.md).
- Refreshed v2 side-by-side overlays for all 10 images + key zoom/comparison visuals: [`project-01-object-detection/evidence/overlays/`](../project-01-object-detection/evidence/overlays/).
  - [`FudanPed00003_before_after.png`](../project-01-object-detection/evidence/overlays/FudanPed00003_before_after.png) — v1 vs. v2 boundary separation (`IoU 0.5639 → 0.3091`).
  - [`FudanPed00009_bg_zoom.png`](../project-01-object-detection/evidence/overlays/FudanPed00009_bg_zoom.png) — distant plaza / bike-rack area.
- Full-window CVAT UI screenshots: [`cvat_ui_fudanped00003_occlusion_fixed.jpg`](../project-01-object-detection/evidence/cvat_screenshots/cvat_ui_fudanped00003_occlusion_fixed.jpg) and [`cvat_ui_fudanped00007_occlusion.jpg`](../project-01-object-detection/evidence/cvat_screenshots/cvat_ui_fudanped00007_occlusion.jpg).
- Final metrics report: [`project-01-object-detection/report.md`](../project-01-object-detection/report.md).
