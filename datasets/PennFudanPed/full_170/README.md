# Penn-Fudan Full Dataset (`full_170`)

Unmodified copy of the complete 170-image Penn-Fudan Pedestrian Database, kept separate from [`../pilot_10/`](../pilot_10/README.md) for clarity and future scaling (e.g., expanded detection batches and polygon segmentation).

## Contents

| Path | Files | Description |
|---|---:|---|
| `PNGImages/` | 170 | All RGB photographs (`FudanPed00001`–`00074`, `PennPed00001`–`00096`) |
| `PedMasks/` | 170 | Instance segmentation masks (`0` = background, `>0` = pedestrian ID) |
| `Annotation/` | 170 | PASCAL Annotation v1.00 TXT files with bounding boxes and mask links |
| `added-object-list.txt` | 1 | Dataset-supplied list of pedestrians added in the later Penn-Fudan release (including previously omitted small/occluded cases) |
| `readme.txt` | 1 | Original unmodified dataset documentation, citation, and copyright notice |

## Notes

- Do **not** edit files inside `full_170/`; store any new or adjudicated annotations in the corresponding project folder (e.g., `project-01-object-detection/`, `project-02-polygon-segmentation/`).
- Source & citation: [Penn-Fudan Pedestrian Database](https://www.cis.upenn.edu/~jshi/ped_html/) (Wang et al., ACCV 2007).
