# Project 01 — Pedestrian Object Detection

## Objective

Create image-level pedestrian bounding-box annotations using CVAT and export them in both CVAT for images 1.1 and COCO 1.0 formats, then evaluate localization and completeness against the supplied Penn-Fudan Pedestrian reference annotations and visual adjudication.

## Pilot scope

- Dataset: Penn-Fudan Pedestrian (`FudanPed00001.png`–`FudanPed00010.png`, [`datasets/PennFudanPed/pilot_10/`](../datasets/PennFudanPed/pilot_10/README.md))
- Images: 10
- Label: `pedestrian`
- Annotation geometry: axis-aligned bounding boxes (Guidelines [v1.1](../guidelines/annotation_guidelines.md))
- Export revision: **v2** (2026-12-29 — `FudanPed00003` occlusion boundaries separated, `FudanPed00005`/`00004` refined, `FudanPed00007` `R3` handbag included per v1.1)
- Reference pedestrians (supplied TXT annotations & PNG masks): 18
- Submitted boxes: 30
- Matching method: exact optimal one-to-one assignment maximizing match count, then sum of IoU (`IoU >= 0.50`)

## Workflow

1. Selected ten source images (`FudanPed00001`–`FudanPed00010`) for the pilot.
2. Created a CVAT task (`P01_Pedestrian_BoundingBoxes_Pilot_10`, task ID `2823518`) with the `pedestrian` label.
3. Annotated identifiable foreground/midground pedestrians with axis-aligned bounding boxes and occlusion flags.
4. Performed visual QA against supplied Penn-Fudan masks and adjudicated all 12 unmatched boxes.
5. Updated guidelines to [v1.1](../guidelines/annotation_guidelines.md), amended the `FudanPed00003` occlusion boundaries and minor polish items in CVAT, and re-exported **v2** XML and COCO JSON.
6. Re-verified export parity and recomputed exact IoU matching across all 10 images.

## Export validation (v2)

| Check | Result |
|---|---|
| CVAT XML images / boxes | 10 / 30 |
| COCO JSON images / boxes | 10 / 30 |
| Box-by-box XML vs. COCO coordinate discrepancies (`> 0.01 px`) | 0 |
| Supplied TXT vs. PNG mask instance count | 18 / 18 (exact 1-to-1) |
| Object categories | 1 (`pedestrian`) |

## Final evaluation summary (v2)

Because the supplied Penn-Fudan masks omit several occluded, truncated, and distant pedestrians, metrics are reported transparently in **two columns**: raw comparison against the unmodified supplied reference, and post-adjudication evaluation against the 30 confirmed foreground/midground pedestrians.

| Metric | Raw vs. Supplied Reference (`n = 18`) | Adjudicated In-Scope Pilot (`n = 30`)¹ |
|---|---:|---:|
| Reference pedestrians | 18 | 30 (18 supplied + 12 omissions) |
| Submitted bounding boxes | 30 | 30 |
| Correctly matched pedestrians (`IoU >= 0.50`) | 18 | 30 |
| Correctly matched pedestrians (`IoU >= 0.75`) | 17² | N/A (12 lack ref masks) |
| Valid pedestrians omitted from supplied masks | — | 12 |
| Unmatched submitted boxes | 12 | 0 |
| Genuine false positives | — | 0 |
| Duplicate annotations | — | 0 |
| Precision (`IoU >= 0.50`) | 0.6000 (18 / 30) | 1.0000 (30 / 30) |
| Recall (`IoU >= 0.50`) | 1.0000 (18 / 18) | 1.0000 (30 / 30) |
| F1-score (`IoU >= 0.50`) | 0.7500 | 1.0000 |
| Mean IoU vs. supplied TXT (`n = 18` matched) | 0.9409 (range: 0.6914–0.9828)² | 0.9409³ |
| Mean IoU vs. supplied PNG masks (`n = 18` matched) | 0.9532 (range: 0.7229–0.9908)² | 0.9532³ |

¹ *Scope note:* Covers identifiable foreground/midground pedestrians. Background cyclists/bike-rack figures in `FudanPed00009.png` are discussed under **Schema & QA findings** below.  
² *v1 → v2 note:* In v2, `FudanPed00007.png` `R3` (`P#21`) was expanded left to include the woman's white shoulder bag per [Guidelines v1.1](../guidelines/annotation_guidelines.md) Section 3. Because Penn-Fudan's own `R3` mask *inconsistently* omits that handbag (while including bags on `FudanPed00004` `R1`, `00005` `R2`, `00007` `R1`, and `00008` `R1`), `R3`'s IoU shifted from `0.9156` → **`0.6914`** vs. TXT (`0.9573` → **`0.7229`** vs. Mask). Excluding `R3`, the other **17** matched boxes average **`0.9556`** (TXT) / **`0.9668`** (Mask).  
³ Mean IoU is computed **only** over the 18 boxes that have pixel-accurate reference boxes/masks; no IoU is fabricated for the 12 unmasked reference omissions.

### v1 → v2 QA remediation highlights

| Change | v1 | v2 | Result |
|---|---:|---:|---|
| `FudanPed00003.png` `P#5`/`P#6` pairwise IoU | 0.5639 | **0.3091** | Swapped/merged occlusion boundaries separated ([before/after](evidence/overlays/FudanPed00003_before_after.png)) |
| `FudanPed00005.png` `R2` IoU (TXT / Mask) | 0.8522 / 0.8843 | **0.8707 / 0.9034** | Tightened left-edge pedestrian box |
| `FudanPed00007.png` `R3` IoU (TXT / Mask) | 0.9156 / 0.9573 | **0.6914 / 0.7229** | Deliberate v1.1 handbag inclusion (exposed Penn-Fudan mask inconsistency) |
| Full-window CVAT UI evidence | Cropped boxes only | **2 full-window captures** | Shows Objects panel, labels, frame counter & `occluded` toggles |

## Per-image results (v2 COCO IDs)

*Note: CVAT reassigns annotation IDs on re-export; IDs below match the current v2 `instances_default.json`.*

| Image | Ref (TXT/Mask) | Submitted | Matched (`>=0.50`) | Matched IoU (vs. TXT) | Unmatched IDs | Adjudication outcome |
|---|---:|---:|---:|---|---|---|
| `FudanPed00001.png` | 2 | 2 | 2 | `P#1`: 0.9827, `P#2`: 0.9499 | — | Clean |
| `FudanPed00002.png` | 1 | 2 | 1 | `P#3`: 0.9665 | `P#4` | Valid omission (occluded woman w/ backpack) |
| `FudanPed00003.png` | 1 | 3 | 1 | `P#7`: 0.9575 | `P#5`, `P#6` | 2 valid omissions — **remediated in v2** (pairwise IoU `0.5639` → `0.3091`) |
| `FudanPed00004.png` | 2 | 4 | 2 | `P#9`: 0.9775, `P#10`: 0.9285 | `P#8`, `P#11` | 2 valid omissions (occluded person behind `R1`; truncated man at left edge) |
| `FudanPed00005.png` | 2 | 3 | 2 | `P#12`: 0.9485, `P#14`: 0.8707 | `P#13` | Valid omission (truncated man at left edge) |
| `FudanPed00006.png` | 2 | 4 | 2 | `P#15`: 0.9528, `P#17`: 0.9735 | `P#16`, `P#18` | 2 valid omissions (2 occluded white-shirt men w/ briefcases) |
| `FudanPed00007.png` | 3 | 5 | 3 | `P#19`: 0.9580, `P#21`: 0.6914, `P#23`: 0.9672 | `P#20`, `P#22` | 2 valid omissions; `P#21` includes white handbag per v1.1 |
| `FudanPed00008.png` | 2 | 3 | 2 | `P#24`: 0.9828, `P#25`: 0.9349 | `P#26` | Valid omission (truncated man w/ bag at left edge) |
| `FudanPed00009.png` | 2 | 2 | 2 | `P#27`: 0.9692, `P#28`: 0.9663 | — | Foreground clean; background cyclists/bike-rack area excluded under documented assumption |
| `FudanPed00010.png` | 1 | 2 | 1 | `P#30`: 0.9588 | `P#29` | Valid omission (occluded white-shirt man w/ bag behind `R1`) |
| **Total** | **18** | **30** | **18** | **Mean: 0.9409** | **12** | **12 valid omissions, 0 FP, 0 duplicates** |

## Visual QA highlights

![FudanPed00003 before and after remediation](evidence/overlays/FudanPed00003_before_after.png)

![CVAT full-window UI — FudanPed00003 updated](evidence/cvat_screenshots/cvat_ui_fudanped00003_occlusion_fixed.jpg)

## Schema & QA findings (documented openly)

1. **`FudanPed00003.png` (`P#5`/`P#6`) — resolved in v2:** The v1 overlapping boxes (`IoU = 0.5639`) were separated cleanly in CVAT (`IoU = 0.3091`). Minor polish remaining if desired: `P#6`'s bottom edge (`y = 395.9`) stops slightly above the middle man's flat black shoe sole (`y ≈ 405`).
2. **`FudanPed00007.png` (`P#21` / `R3`) — accessory-rule inconsistency in reference masks:** Including the distant woman's white handbag followed [Guidelines v1.1](../guidelines/annotation_guidelines.md) Section 3 (matching Penn-Fudan's own foreground masks) while lowering IoU against `R3`'s unbagged reference mask (`0.6914` TXT / `0.7229` Mask).
3. **`FudanPed00009.png` — cyclist vs. pedestrian ambiguity & missing escalation path:** Background figures appear behind the bicycle rack (a cyclist on the far right, people interacting with parked bikes, and a small group near the doorway). Lacking explicit rules or a lead to escalate to during annotation, the annotator excluded cyclists and people appearing to use bicycles; [Guidelines v1.1](../guidelines/annotation_guidelines.md) now defines cyclists vs. parked-bike pedestrians, a `40 px` minimum-height threshold, and the `uncertain_escalate` protocol.
4. **Minor attribute note:** `FudanPed00005.png` `P#13` (left-edge truncated man) is flagged `occluded = false` in v2 (previously `true` in v1); acceptable if treating `occluded` separately from image-edge truncation, though worth harmonizing across all edge-truncated boxes in future batches.

## Deliverables

- [`annotations/cvat_annotations.xml`](annotations/cvat_annotations.xml) (v2)
- [`annotations/instances_default.json`](annotations/instances_default.json) (v2)
- [`evidence/overlays/`](evidence/overlays/) (10 refreshed side-by-side overlays + `FudanPed00003_before_after.png`, `FudanPed00003_zoom.png`, `FudanPed00009_bg_zoom.png`)
- [`evidence/cvat_screenshots/`](evidence/cvat_screenshots/) (10 cropped box screenshots + 2 full-window CVAT UI screenshots)
- Discrepancy log: [`../evaluation/ground_truth_discrepancy.md`](../evaluation/ground_truth_discrepancy.md)
- Reproducible evaluation script: [`../evaluation/evaluate_pilot.ps1`](../evaluation/evaluate_pilot.ps1)
- Guidelines: [`../guidelines/annotation_guidelines.md`](../guidelines/annotation_guidelines.md) (v1.1)
- Source pilot subset: [`../datasets/PennFudanPed/pilot_10/`](../datasets/PennFudanPed/pilot_10/README.md)

## Next steps

1. Start **Project 02** (polygon segmentation) using the adjudicated pedestrian set and v1.1 accessory rules.
2. Add **Project 03** (video annotation & multi-frame tracking) once the active task is complete.
