# Penn-Fudan Pedestrian Dataset

This directory separates the **10-image pilot subset** used in Project 01 from the **full 170-image Penn-Fudan Pedestrian dataset**, so reviewers can inspect active portfolio work without sorting through all 510 dataset files.

## Structure

```text
datasets/PennFudanPed/
├── README.md        # This overview
├── pilot_10/        # 10-image subset used for Project 01 object detection & QA
│   ├── README.md
│   ├── PNGImages/   # FudanPed00001.png – FudanPed00010.png
│   ├── PedMasks/    # Corresponding instance masks (0 = background, >0 = pedestrian ID)
│   └── Annotation/  # Corresponding PASCAL v1.00 reference annotations
└── full_170/        # Complete unmodified Penn-Fudan Pedestrian dataset
    ├── README.md
    ├── PNGImages/   # 170 RGB images (FudanPed00001–00074, PennPed00001–00096)
    ├── PedMasks/    # 170 instance segmentation mask PNGs
    ├── Annotation/  # 170 PASCAL v1.00 annotation TXT files
    ├── added-object-list.txt
    └── readme.txt   # Original dataset README from UPenn
```

## Quick comparison

| Folder | Images | Masks | TXT Annotations | Purpose |
|---|---:|---:|---:|---|
| [`pilot_10/`](pilot_10/README.md) | 10 | 10 | 10 | Active evaluation subset for [Project 01](../../project-01-object-detection/report.md) (18 supplied ref instances; 30 adjudicated foreground/midground instances) |
| [`full_170/`](full_170/README.md) | 170 | 170 | 170 | Complete baseline dataset retained for future annotation batches and scaling |

*Note:* The 10 files in `pilot_10/` are an exact copy of `FudanPed00001`–`FudanPed00010` from `full_170/` so that the pilot folder is self-contained for quick review and evaluation scripts. CVAT screenshots and QA overlays live under [`project-01-object-detection/evidence/`](../../project-01-object-detection/evidence/).

## Attribution & redistribution notice

Source: [Penn-Fudan Pedestrian Database (UPenn)](https://www.cis.upenn.edu/~jshi/ped_html/)  
Publication: Liming Wang, Jianbo Shi, Gang Song, I-fan Shen, *"Object Detection Combining Recognition and Segmentation"*, ACCV 2007.

Copyright remains with the original authors and copyright holders. Consult the original [`readme.txt`](full_170/readme.txt) before redistributing or using these images/masks outside scholarly, technical, or portfolio review contexts.
