# CogniChem compliance fork

This repository is a [Cognitive-Chemistry-Labs](https://github.com/Cognitive-Chemistry-Labs) fork of
[RosettaCommons/RFantibody](https://github.com/RosettaCommons/RFantibody) for use with
[`tool-rf-antibody`](https://github.com/Cognitive-Chemistry-Labs/tool-rf-antibody).

## Removed for license compliance

| Asset / feature | Reason |
|-----------------|--------|
| `scripts/scoring/` (PyRosetta `minterface.py`, etc.) | Proprietary PyRosetta — cannot ship |
| `RF2_ab.pt` download and defaults | Rosetta-DL **non-commercial** weights |
| Antibody RF2 auto-default in CLI / configs | Same as above |

## Supported inference path

| Stage | Weights | License |
|-------|---------|---------|
| RFdiffusion | `RFdiffusion_Ab.pt` | Permissive (see upstream LICENSE) |
| ProteinMPNN | `ProteinMPNN_v48_noise_0.2.pt` | MIT (upstream) |
| RF2 (TCR-MHC only) | `RFab_noframework-nosidechains-5-10-23_trainingparamsadded.pt` | CC-BY-4.0 (Zenodo) |

Antibody design pipeline in this fork ends after **ProteinMPNN** (RFdiffusion → ProteinMPNN).
Use `rf2` only with `--weights` pointing at the Zenodo TCR checkpoint (see README TCR section).

Upstream RosettaCommons may restore full antibody RF2; this fork will not reintroduce NC assets
without a commercial license path.
