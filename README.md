# Image Annotation Portfolio

A practical computer-vision data annotation portfolio demonstrating image annotation with CVAT, bounding-box localization, quality assurance, reference-set discrepancy adjudication, dataset validation, and structured exports.

## Project status

**Current stage:** Project 01 — Pedestrian object detection (**v2 completed & visually verified**; `FudanPed00003` occlusion boundaries remediated, Guidelines v1.1 published, full-window CVAT UI evidence added).

### Project 01 pilot snapshot (v2)

| Item | Raw vs. Supplied Ref | Adjudicated In-Scope Pilot¹ |
|---|---:|---:|
| Images evaluated (`FudanPed00001`–`00010`) | 10 | 10 |
| Export parity (CVAT XML vs. COCO JSON) | 30 / 30 boxes (0 diffs) | 30 / 30 boxes (0 diffs) |
| Reference pedestrians | 18 | 30 (18 supplied + 12 valid omissions) |
| Matched pedestrians (`IoU >= 0.50`) | 18 | 30 |
| Matched pedestrians (`IoU >= 0.75`) | 17² | N/A |
| Genuine false positives / duplicates | — | 0 / 0 |
| Precision (`IoU >= 0.50`) | 0.6000 (18 / 30) | 1.0000 (30 / 30) |
| Recall (`IoU >= 0.50`) | 1.0000 (18 / 18) | 1.0000 (30 / 30) |
| F1-score (`IoU >= 0.50`) | 0.7500 | 1.0000 |
| Mean IoU vs. TXT / vs. PNG masks (`n = 18` matched) | 0.9409 / 0.9532² | 0.9409 / 0.9532² |

¹ Covers identifiable foreground/midground pedestrians. Background cyclists/bike-rack figures in `FudanPed00009.png` are documented openly in the [Project 01 report](project-01-object-detection/report.md) and [discrepancy log](evaluation/ground_truth_discrepancy.md).  
² In v2, `FudanPed00007.png` `R3` includes the woman's white shoulder bag per [Guidelines v1.1](guidelines/annotation_guidelines.md) (Penn-Fudan's `R3` mask omits it inconsistently), lowering `R3` IoU from `0.9156` → `0.6914` vs. TXT. Excluding `R3`, the remaining 17 matched boxes average **`0.9556`** (TXT) / **`0.9668`** (Mask).

## Project roadmap

1. **Project 01 — Object detection:** pedestrian bounding boxes, export validation, and visual QA *(pilot evaluated; minor polish queued)*.
2. **Project 02 — Polygon segmentation:** visible pedestrian boundaries and instance mask exports.
3. **Project 03 — Video annotation:** multi-frame object tracking, interpolation, occlusion handling, and temporal QA *(upcoming)*.
4. **Portfolio polish:** reproducible evaluation scripts, full-UI CVAT evidence, and summary presentation.

## Repository structure

```text
image-annotation-portfolio/
├── README.md
├── project-01-object-detection/
│   ├── report.md                              # Final pilot metrics & honest QA findings
│   ├── annotations/
│   │   ├── cvat_annotations.xml               # CVAT for images 1.1 export
│   │   └── instances_default.json             # COCO 1.0 JSON export
│   └── evidence/
│       ├── unmatched_review_preliminary.jpg   # Preliminary contact sheet
│       ├── cvat_screenshots/                  # 10 CVAT box-view screenshots
│       └── overlays/                          # 10 side-by-side ref-vs-pred overlays + 2 zooms
├── guidelines/
│   └── annotation_guidelines.md               # Annotation policy (v1.1)
├── evaluation/
│   ├── evaluate_pilot.ps1                     # Zero-dependency parity & IoU evaluation script
│   └── ground_truth_discrepancy.md            # Closed visual adjudication log (12 omissions)
└── datasets/
    └── PennFudanPed/
        ├── README.md                          # Dataset layout & attribution overview
        ├── pilot_10/                          # Self-contained 10-image pilot subset
        └── full_170/                          # Full unmodified 170-image baseline dataset
```

## Tools and formats

- [CVAT](https://www.cvat.ai/) for annotation, occlusion flagging, and review.
- COCO 1.0 JSON for structured object-detection annotations.
- CVAT for images 1.1 XML as a native-format annotation backup.
- Exact optimal one-to-one IoU matching (`IoU >= 0.50`) + full-resolution visual adjudication.

## How to reproduce the pilot metrics

From the repository root on Windows (no extra packages required):

```powershell
powershell -ExecutionPolicy Bypass -File evaluation\evaluate_pilot.ps1
```

The script checks XML/COCO parity, image bounds, TXT-vs-mask instance counts, pairwise overlaps, and exact one-to-one IoU matching (`IoU >= 0.50` and `0.75`).

## Dataset and attribution

The portfolio uses the Penn-Fudan Pedestrian Database, organized inside [`datasets/PennFudanPed/`](datasets/PennFudanPed/README.md) with the active 10-image subset ([`pilot_10/`](datasets/PennFudanPed/pilot_10/README.md)) separated from the complete unmodified 170-image release ([`full_170/`](datasets/PennFudanPed/full_170/README.md)).

Source: [Penn-Fudan Pedestrian Database (UPenn)](https://www.cis.upenn.edu/~jshi/ped_html/)  
Publication: Liming Wang, Jianbo Shi, Gang Song, I-fan Shen, *"Object Detection Combining Recognition and Segmentation"*, ACCV 2007.

Copyright remains with the original authors. See [`datasets/PennFudanPed/full_170/readme.txt`](datasets/PennFudanPed/full_170/readme.txt) for original terms before any redistribution or derivative release.

## Key deliverables

- [Project 01 final pilot report](project-01-object-detection/report.md)
- [Annotation guidelines (v1.1)](guidelines/annotation_guidelines.md)
- [Ground-truth discrepancy & adjudication log](evaluation/ground_truth_discrepancy.md)
- [Reproducible evaluation script](evaluation/evaluate_pilot.ps1)
- [Visual QA overlays](project-01-object-detection/evidence/overlays/)
- [Dataset organization README](datasets/PennFudanPed/README.md)
