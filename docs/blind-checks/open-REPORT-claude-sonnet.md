# Reproduction of Zhou et al. (2019), "Examining Gender Bias in Languages with Grammatical Gender"

Scripts are in `work/` (`lib.py`, `s01_basics.py`, `s02_table1.py`, `s03_dirs_shift.py`, `s04_table2.py`, `s05_transl.py`). Run each with
`uv run --no-project --python 3.12 --with numpy --with scikit-learn --with scipy python sNN_*.py`.
Notebook cell numbers are 0-based. The notebook was reproduced from its saved outputs plus my own re-implementation on the released MUSE vectors (first 50,000 words, as the notebook does; 200,000 for word translation).

## What could not be run or determined
- Hard-debiased English vectors, the re-aligned `debiased_aligned_{EN,ES,FR}`, the `ori_/deEN_offset_debiased_*` and `hybrid_*` embeddings, and the SemEval-2017 word-similarity data are not released. So every mitigated column (Shift EN, De-Align, Hybrid Ori/EN), the word-similarity rows, and Figures 2-3 could not be rebuilt. I only checked them against the notebook's saved outputs.
- Unreleased inputs: `5000_masculine_es` and similar, `female_occupation.txt`, `WEFAT_occupations.txt`, `genbiasmt-master/`, `DE_*` files, the German vectors. I used the released `feminine/masculine_nouns_*` files (names differ; the first 3000 in-vocabulary pairs reproduce the notebook's accuracies exactly, so they are probably the same data).
- Figure 4 (Spearman 0.45, p=0.0004) has no code in the notebook (`grep spearman` finds nothing) and needs the English WEAT lists. Not checked.

## Results

### Sec 2.1: grammatical-gender direction (LDA accuracy 0.92 ES / 0.83 FR, 5-fold) - PARTLY
- I get 5-fold accuracy with the notebook's 3000 pairs: ES 0.914 (SVC) / 0.917 (LDA), FR 0.826 / 0.826. The numbers match (cells 73, 84 print 0.9140 and 0.8258), but the notebook's reported number is from `LinearSVC` (cells 73, 84), not LDA as the paper says. The direction used downstream (cell 78) is also the SVC weight vector. SVC and LDA directions agree (cos 0.98 ES, 0.99 FR), so the practical effect is small.
- Context for the accuracy: spelling alone (feminine iff ends in -a for ES, -e for FR) already gives 0.71 ES / 0.61 FR on these lists. Part of the accuracy is surface form carried by fastText subwords, not abstract grammatical gender.

### Sec 2.1: cos(d_PCA, d_g) = 0.389 - REPRODUCES (with caveats)
- cos(PCA direction, SVC direction) = 0.3885 ES (paper 0.389). With the paper's stated LDA direction it is 0.377. FR: 0.363 (not in paper).
- The PCA direction is computed with a bug (below), but the bug barely moves the direction (cos 0.995 ES, 0.983 FR with the corrected one), so the number is robust to it.

### Table 1: monolingual MWEAT, Original row - REPRODUCES
- ES Original diff: I get 3.6918 (paper 3.6918, exact). FR: I get 2.3958 (paper 2.3437). The FR difference is 0.05, probably due to the FR occupation list or definitional-word edits between runs (the notebook edits `FR_defs` in place in several cells, e.g. 281 vs 47). I cannot say which.
- p-value with the notebook's permutation scheme (1000 random re-partitions of the 116 words, `stat > observed`): 0.001 for both languages (paper 0.0000, i.e. none of 1000). Fine.

### Table 1: Shift Ori, Hybrid Ori, Shift EN, De-Align rows - DOESN'T / CAN'T TELL
- Shift Ori ES: my reimplementation (shift the 58 occupation pairs and the attribute pairs along the semantic direction) gives diff 0.3088 (paper 0.3090), p = 0.277 (paper 0.1130). FR: diff 0.065 and p = 0.001, vs paper 0.2446 / 0.147. The notebook's own saved cell 306 shows the same FR diff 0.0649 and p 0.019, not the paper's 0.2446/0.147.
- The notebook's saved output for Hybrid Ori ES (cell 305) is diff 0.3090, p 0.269. The paper prints p = 0.733, which is close to 1 - 0.269 = 0.731. That looks like the complement of the notebook's value (the code computes P[null > observed], the usual one-sided p-value; the paper's value fits P[null <= observed]). Inferred from numbers, not shown in code.
- Shift Ori and Hybrid Ori have identical diffs (0.3090 / 0.2446) in the paper but p-values 0.113 vs 0.733 (ES) and 0.147 vs 0.529 (FR). With identical statistics, differing p-values mean the null distributions differ, i.e. the two rows are not the same procedure on the same data; the release cannot explain it (aligned ES vectors are essentially the original ES vectors, cell 284 vs 279 offsets agree to 5 digits).
- FR Table 1 numbers do not match any saved notebook output.

### Table 2: word translation - REPRODUCES (Original row), PARTLY (rest)
- Original, nearest neighbour by cosine, 1500 test queries, 200k candidates: EN-ES 79.2/89.0, ES-EN 79.2/88.9, EN-FR 78.2/89.4, FR-EN 76.1/88.1. All match the paper's Original column.
- The paper's Shift columns show EN-ES 80.7/90.3 and EN-FR 79.9/91.1, differing from Original. Shift (and Hybrid, which uses different English) only modifies about 70 ES words and nothing in English; a 1.5-point P@1 change (~22 queries) from that is implausible, and Shift/Hybrid share identical numbers in all five mitigated columns. These could not be rerun; they look like a different retrieval setting (e.g. CSLS) than the Original column. Unresolved.

### Table 2: word-pair translation (ASD, MRR) - PARTLY
- Original, my reimplementation of cells 347/351 on the released vectors: EN-ES ASD 0.111, F MRR 0.210, M MRR 0.684, gap 0.474 (paper 0.108 / 0.207 / 0.694 / 0.487). EN-FR ASD 0.119, F 0.187, M 0.644, gap 0.457 (paper 0.121 / 0.166 / 0.655 / 0.489). Close but not exact (differences of 0.01-0.03).
- Hybrid Ori FR: the saved notebook output of cell 352 (0.0735 / 0.3128 / 0.6393) matches one paper column exactly. This part of the table is traceable to the notebook but could not be rerun.
- Whether the gap is bias at all is doubtful, see issue 1.

### Section 4.4 / Figure 4 (Spearman 0.45) - CAN'T TELL FROM THE RELEASE
- No code for it, and it needs unreleased English lists.

### Figures 1-3, claim that Hybrid Ori "significantly reduces bias" - CAN'T TELL / PARTLY
- Figures need unreleased embeddings. The reduction is by construction (issue 3).

## Issues

| # | Where | What | Matters | Certainty |
|---|-------|------|---------|-----------|
| 1 | Sec 4.3 "Word Pair Translation"; cells 345, 351-354; file `WordPair_adj_EN_ES_FR` | The 7 adjectives are all masculine or invariant forms (trabajador, bueno, amable, feliz, fiable, malo, mejor; FR travailleur, bon, aimable, heureux, fiable, mauvais, meilleur). The paper's example is "buena" (feminine) but no feminine adjective is ever used. With a masculine adjective, agreement predicts the masculine occupation ranks higher, so M MRR > F MRR (gap ~0.47) is what a correct model gives; calling it bias conflates agreement with bias. Four of the 7 are gender-invariant in ES, which should favour neither, yet the gap is not reported per adjective. | High: the headline "0.49 MRR gap" is largely a design artifact | Checked in files and code |
| 2 | Cell 351-354, 347 | MRR denominators only count items found in the top 999 (female found 367/406, male 404/406 in my rerun), dropping the worst cases; ranks are within the first 50k words and exclude only the adjective itself. Survivor bias, different n for F and M. | Medium-low (my missing=0 variant: F 0.189, M 0.680, gap 0.49) | Computed |
| 3 | Sec 3.2-3.3; cells 292-300, 310, 312 | Mitigation shifts exactly the 58/23 occupation pairs (and the definitional attribute words), then evaluation is on the same words. The shift per pair is set so the pair's projections are symmetric (Eq. 4), so the MWEAT drop is guaranteed in-sample. Shifts are per word and cannot generalise: in my held-out check (shift half the pairs, test the other half) the statistic is exactly unchanged (ES 2.044, FR 1.241). No unseen occupations are evaluated. | High for the "effectively mitigates" claim | Checked by computation |
| 4 | Sec 4.2, Eq. for MWEAT; cell 217/222 | The paper describes cosine similarity (Eq. in Sec 2.1); the code uses a raw dot product (`.dot`). Vectors are unit-norm here (checked: norms 1.000), so equivalent for these files, but it is not true of the debiased/shifted vectors, which are not renormalised after the shift (cells 292-300), so the shifted-vs-original comparison mixes dot products of unnormalised vectors. | Low-medium | Checked (norms); the unnormalised effect inferred |
| 5 | Cells 36, 40, 48, 123, 124 (`doPCA`), Sec 2.1 | Operator-precedence bug: `center = a + b/2` instead of `(a+b)/2`, so the PCA rows are `-b/2` and `b/2 - a`, not `+-(a-b)/2`. Variance explained by PC1 falls from 0.44 to 0.24 (ES) and 0.38 to 0.25 (FR) relative to the correct computation (Bolukbasi). Direction nearly unchanged (cos 0.995, 0.983), so conclusions survive. Cells 123-124 use a different (cumulative `center +=`) variant, also wrong. | Low | Computed |
| 6 | Cell 58, 65, 82, 108; Sec 2.1 | The "3000 masculine / 3000 feminine nouns" lists contain non-nouns (e.g. ES: que, extremadamente, gran; FR: constater, faire, grand, souhaitez, vendredi labelled masculine fine but verbs/adjectives are not nouns), and their gender is then inferred from automatic tagging, not verified. Pairs made by `zip` of unequal-length lists, so pairing is arbitrary (irrelevant to the classifier, relevant to the "pairs" the paper alludes to and to the PCA variant in cell 59). | Medium: the grammatical direction and 0.92/0.83 accuracies rest on noisy labels; accuracy partly spelling (0.71 / 0.61 baseline) | Checked in files |
| 7 | Sec 2.1 vs cells 73-77 | Paper says LDA; code uses LinearSVC for the direction and the reported accuracy. | Low | Checked |
| 8 | Sec 2.1 | Grammatical-gender direction is learned from inanimate nouns mixed with animate ones and is then projected out of the semantic direction (Eq. for d_s). Since the semantic pairs (mujer/hombre etc.) are themselves grammatically gendered, orthogonalising removes real semantic variance (d_s vs d_PCA cos is only 0.92 for ES, cell 78) and the result depends on the arbitrary linear classifier (SVC vs LDA vs PCA variant of cell 59 give cos -0.44 with each other in FR, cell 113). | Medium | Cell outputs + inferred |
| 9 | Table 1 p-values; cell 230 `_weat_pval` | The test statistic is `abs(abs(sum_male) - abs(sum_female))` (always >= 0, direction lost); the permutation mixes male and female forms from different lexemes, so it tests "are the two groups distinguishable" and not specifically asymmetry per pair; 1000 random permutations (resolution 0.001, and 0.0000 reported for 0 hits); `stat > observed` (strict) used. | Medium | Checked in code |
| 10 | Table 1 vs notebook (cells 305, 306) | Paper's p for Hybrid Ori ES (0.733) ~ 1 minus notebook (0.269); FR Shift Ori numbers (0.2446, 0.147) do not match notebook cell 306 (0.0649, 0.019); Shift Ori and Hybrid Ori share statistics but not p-values. | High for Table 1 | Computed / saved outputs; cause inferred |
| 11 | Cells 307, 296 | Typos that change results: cell 307 overwrites `hybrid_ori_FR_embeddings` (not `hybrid_ori_ES_defs_embeddings`) with `debiased_aligned_FR_embeddings` and shifts it; cell 296 divides by `FR_DAed_semantic_gender_direction.dot(FR_semantic_gender_direction)` (mixed directions) for the first word of each pair; cell 274 mixes `debiased_aligned_FR` and `french_embeddings`. Notebook cells are also out of order (state-dependent), so results depend on execution history. | Medium (Table 1/2 FR) | Checked in code |
| 12 | Cells 215, 280, 302; Sec 4.1 | FR attribute words contain duplicates ('femme' twice, 'fille' twice) and a name (louise, gabriel); ES list has "tio" (no accent) and Maria/Juan names dropped inconsistently; attribute words = the words used to define the direction (circular) and are themselves shifted (cells 292-300). `ES_neutral_words` (cell 31) contains untranslated 'over','than','most'. | Low-medium | Checked |
| 13 | Table 2, Original vs Shift columns | Original EN-ES word translation 79.2/89.0 equals the ES-EN value; mitigated columns change though English is untouched; five mitigated columns identical. Likely mixed settings or copy errors. | Medium | Inferred |
| 14 | Sec 4.1 | Only 58 ES / 23 FR occupations, 7 adjectives; no confidence intervals; many occupations have a non-unique English gloss ("registrar" for secretario, "tory" for conservador, "commissioned" for encargado, "maestro" for maestro; cell 212); occupations that are also ordinary nouns (música, cartera, herrera, grabadora=recorder) are included. Anchors from these glosses feed Shift EN. | Medium | Checked |
| 15 | Notebook data | Embeddings filtered to 50,000 words; `load_vec` uses `errors='ignore'`; German vectors/files referenced but absent. | Low | Checked |

## What holds up
- The Original rows that can be recomputed from released data reproduce: ES MWEAT diff 3.6918 (exact), word translation 79.2/89.0, 79.2/88.9, 78.2/89.4, 76.1/88.1 (exact), cos(d_PCA, d_g) 0.389, classifier accuracies 0.914/0.826.
- Masculine and feminine occupation forms do differ systematically in their association with male/female definition words (ES: mean association +2.99 vs -6.68). The qualitative observation that the feminine form is farther from the English word than the masculine form (MRR gap ~0.46-0.47 on my rerun) is real, but see issue 1 for why it is not evidence of bias.
