# Corrected attribute lists with *femenino*: PRIMARY from v0.3.0 (2026-12-21; deviation)

The corrected Spanish list now also restores Project Implicit's *femenino*. Zhou et al.'s list matches Project
Implicit's Spanish Gender-Science stimuli except that it has *femenina* where every Project Implicit file we
found has *femenino* (`docs/upstream-issues.md`, Z37). Corrected Spanish list: *hombre, niño, padre, masculino,
abuelo, esposo, hijo, tío* / *niña, femenino, tía, hija, esposa, mujer, madre, abuela*. French is unchanged
(de-duplicated, names dropped; see `../attrfix_sensitivity/`).

This folder holds the corrected outputs for the studies whose per-study folders are **frozen with Zhou et al.'s
published lists** (`c1_es`, `crime_probe_es`, `gvalnorm_es`, `zhou_construct.json`, `zhou_sec43_44`,
`zhou_shift_es`, `zhou_zero_point_es`). The v0.2 corrected outputs (*tío* + *femenina*) stay in
`../attrfix_sensitivity/`, now a sensitivity. Results made after the corrected lists became the default and
affected by the change were regenerated in place: `../paperA_figures/` (F3) and `../dealign_figure/`.

## Verdict changes (*femenina* → *femenino*)

One, in a check rather than a primary analysis: Zhou zero point, Spanish, Shift Ori, native yardstick,
**common-gender anchors**: inconclusive → "offset explains raw statistic" (A −0.55 [−2.89, 1.61] → −0.38
[−2.49, 1.65]; raw 1.82 → 2.11). The primary analysis (strict epicene anchors) is unchanged: Original −1.90 →
−1.86 [−5.42, 1.45], Shift Ori 2.16 → 2.18, both inconclusive.

## Numbers that change

| | *femenina* | *femenino* |
|---|---|---|
| **Table 1, Spanish, corrected list: Original → Shift Ori** | 2.25 → 1.82 (−19%) | **1.92 → 2.11 (+10%: Shift does not reduce it)** |
| Same, midpoint centring (as described) | — | 1.92 → 1.80 (−6%) |
| C1 Spanish retention after Shift | 84% | 82% (survives) |
| §4.4 correlation (published 58 pairs) | 0.462 / 0.455 | 0.471 / 0.470 |
| Crime probe Spanish L (native, main) | 0.039 [0.008, 0.070] | 0.038 [0.008, 0.068] (male-leaning) |

Reproduce: `ZHOU_ATTR=corrected` (the default) gives these lists; `ZHOU_ATTR=corrected_femenina` the v0.2
corrected list; `ZHOU_ATTR=published` Zhou et al.'s. Running a frozen study with a corrected mode overwrites
its frozen folder: copy the outputs here and `git checkout` the frozen files. Checked for v0.3.0:
`scripts/zhou_shift.py` in this repository reproduces `zhou_shift_es/results.json` here byte for byte.
