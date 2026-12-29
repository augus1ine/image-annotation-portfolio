# Image Annotation Portfolio

A practical computer-vision data annotation portfolio focused initially on pedestrian imagery. The project demonstrates image annotation with CVAT, bounding-box localization, polygon segmentation, annotation quality assurance, dataset validation, and structured exports.

## Project status

**Current stage:** Project 01 — Pedestrian object detection (pilot completed; visual QA and adjudication in progress).

### Current pilot snapshot

| Item | Verified value |
|---|---:|
| Images in COCO export | 10 |
| Bounding-box annotations in COCO export | 30 |
| Object categories | 1 (`pedestrian`) |
| CVAT XML images | 10 |
| CVAT XML boxes | 30 |
| Export formats | CVAT for images 1.1 XML; COCO 1.0 JSON |

The two uploaded exports agree on the number of images and boxes. This is a structural consistency check; it does **not** establish that every pedestrian was correctly identified or localized.

## Project roadmap

1. **Object detection:** annotate pedestrians with bounding boxes.
2. **Polygon segmentation:** annotate visible pedestrian boundaries using polygons.
3. **Annotation QA:** review labels, geometry, completeness, occlusion and truncation.
4. **Evaluation:** compare annotations with reference data, adjudicate disagreements, and report suitable metrics.
5. **Presentation:** publish reproducible evidence, methods, limitations and findings.

## Repository structure

```text
project-01-object-detection/
  annotations/
    cvat_annotations.xml
    instances_default.json
  evidence/
  report.md
guidelines/
  annotation_guidelines.md
evaluation/
  ground_truth_discrepancy.md
```

## Tools and formats

- [CVAT](https://www.cvat.ai/) for annotation and review.
- COCO 1.0 JSON for structured object-detection annotations.
- CVAT for images 1.1 XML as a native-format annotation backup.

## Dataset and attribution

The pilot uses ten selected images from the Penn-Fudan Pedestrian dataset. The original photographs and corresponding pedestrian masks are maintained separately from the annotation exports. Consult the dataset's original distribution terms and cite the source in any public redistribution or derivative release. Do not assume that uploading this repository automatically grants redistribution rights to the source images or masks.

Dataset reference: [Penn-Fudan Pedestrian dataset page](https://www.cis.upenn.edu/~jshi/ped_html/).

## Quality and reporting policy

Reference annotations are comparison material, not unquestionable ground truth. An annotation that does not match a reference instance must be visually adjudicated before being called a false positive. In particular, occluded, truncated or small pedestrians may be absent from the supplied masks.

No final precision, recall, F1-score or mean IoU is claimed in this repository until the matching procedure, reference completeness and all disputed instances have been independently checked and documented.

## Current deliverables

- [Project 01 report](project-01-object-detection/report.md)
- [Annotation guidelines](guidelines/annotation_guidelines.md)
- [Reference discrepancy log](evaluation/ground_truth_discrepancy.md)
