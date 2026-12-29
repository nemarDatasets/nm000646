[![DOI](https://img.shields.io/badge/DOI-10.82901%2Fnemar.nm000646-blue)](https://doi.org/10.82901/nemar.nm000646)

# Left Ankle fNIRS MI Dataset

## Overview

BIDS-NIRS 1.10.0 raw dataset of 22 continuous-wave fNIRS recordings from 22 participants (`sub-p001` to `sub-p022`) performing motor imagery of the left ankle (`task-motorimagery`). Each participant has one recording and there are no session labels. Total recording duration is 1.1162 hours.

Each recording is a SNIRF file with 40 raw-intensity (`NIRSCWAMPLITUDE`) channels at 10.17 Hz (10.1725 Hz exact), acquired with a NIRx NIRSport2 system using 8 sources, 8 detectors, 20 source-detector pairs, and wavelengths 760 and 850 nm.

| Subject | Channels | Sampling rate (Hz) | Duration (s) | Events |
| --- | ---: | ---: | ---: | ---: |
| `sub-p001` | 40 | 10.1725 | 178.0 | 14 |
| `sub-p002` | 40 | 10.1725 | 193.6 | 15 |
| `sub-p003` | 40 | 10.1725 | 178.1 | 14 |
| `sub-p004` | 40 | 10.1725 | 182.4 | 15 |
| `sub-p005` | 40 | 10.1725 | 181.9 | 15 |
| `sub-p006` | 40 | 10.1725 | 180.6 | 14 |
| `sub-p007` | 40 | 10.1725 | 181.8 | 15 |
| `sub-p008` | 40 | 10.1725 | 181.7 | 15 |
| `sub-p009` | 40 | 10.1725 | 184.1 | 15 |
| `sub-p010` | 40 | 10.1725 | 181.5 | 14 |
| `sub-p011` | 40 | 10.1725 | 184.1 | 15 |
| `sub-p012` | 40 | 10.1725 | 181.7 | none |
| `sub-p013` | 40 | 10.1725 | 182.2 | 15 |
| `sub-p014` | 40 | 10.1725 | 181.5 | 15 |
| `sub-p015` | 40 | 10.1725 | 182.6 | 15 |
| `sub-p016` | 40 | 10.1725 | 180.4 | 14 |
| `sub-p017` | 40 | 10.1725 | 185.1 | 3 |
| `sub-p018` | 40 | 10.1725 | 186.3 | 15 |
| `sub-p019` | 40 | 10.1725 | 181.7 | 15 |
| `sub-p020` | 40 | 10.1725 | 182.1 | 15 |
| `sub-p021` | 40 | 10.1725 | 184.5 | 15 |
| `sub-p022` | 40 | 10.1725 | 182.6 | none |

## Source

- Dataset: [Left Ankle fNIRS MI Dataset](https://doi.org/10.6084/m9.figshare.29979727.v1), Figshare, Version 1, DOI `10.6084/m9.figshare.29979727.v1`, licence CC-BY-4.0.
- Paper: Khan et al. (2025), *Open-access fNIRS dataset for motor imagery of lower-limb knee and ankle joint tasks*, Frontiers in Robotics and AI, [doi:10.3389/frobt.2025.1695169](https://doi.org/10.3389/frobt.2025.1695169).

Please cite both. The project published six Figshare datasets (right, left and both ankles; right, left and both knees). This repository holds only the one named above.

## Participants

The Figshare record describes 22 healthy participants. The paper describes 21 healthy participants and one participant with a right above-knee amputation. The `sub-` labels do not follow the participant numbers of the paper, so its age, sex and handedness table is not reproduced here.

## Task and events

The paper describes a 45 s initial rest, three cycles of 5 s plantarflexion imagery, 10 s rest, 5 s dorsiflexion imagery and 10 s rest, and a 45 s final rest.

`*_events.tsv` is present for 20 of 22 subjects. `sub-p012` and `sub-p022` have none because their source SNIRF files contain no stimulus groups. Most event files have 15 events; the exceptions are `sub-p001` (14), `sub-p003` (14), `sub-p006` (14), `sub-p010` (14), `sub-p016` (14), `sub-p017` (3). `trial_type` keeps the numeric codes `0` and `1` from the source files, which do not state what the codes mean. The `duration` of 10 s is also the value stored in the source files.

## What was converted

All 22 raw SNIRF recordings of the release were converted. Signals, time vectors, stimulus groups and probe geometry are unchanged. The subject identifier in each SNIRF file is the BIDS label without the `sub-` prefix, and `MeasurementDate` is anonymized to `1985-01-01` (`MeasurementTime` `00:00:00`).

Versions before 1.0.29 held only 12 of the 22 recordings: participants recorded on the same day have files with the same name upstream, and only one file per name had been kept. `sub-p013` to `sub-p022` were added in version 1.0.29; earlier subjects are unchanged.

Not included: the Homer `.nirs` and NIRx native copies of the same recordings, the band-pass filtered copies (CSV and SNIRF), and the GLM results. They remain available from Figshare. Earlier commits of this repository also hold 12 source ZIP archives, removed in version 1.0.16, which contain 12 `.roh` and 11 `.acc` NIRx auxiliary files (numeric, semicolon-delimited).

## Directory layout

- `sub-p*/nirs/`: SNIRF recording with `_nirs.json`, `_channels.tsv`, `_optodes.tsv`, `_coordsystem.json` and, where available, `_events.tsv`.
- `derivatives/fnirs-montage/`: optode and channel positions in fsaverage space (one montage shared by all 22 recordings).
- `derivatives/neuralreport/`: quality-control report for all 22 recordings.
- `code/`: conversion, processing and quality-control code.

## Ethics

The paper reports: "Ethical approval for the study was granted by the Ethical Committee at Air University (Approval No. AU/EA/2021/03/003)." Its ethics statement gives the same sentence with Approval No. AU/EA/2023/02/008. Participants gave written informed consent.

## Licence

CC-BY-4.0; see `LICENSE`.
