# zhou-embeddings-replication

Code, word lists and results for our reproduction and reanalysis of Zhou et al. (2019), "Examining Gender Bias in Languages with Grammatical Gender" (EMNLP-IJCNLP 2019; upstream code: https://github.com/shaoxia57/Bias_in_Gendered_Languages).

The repository includes the analysis scripts, frozen inputs, results and checks for the accompanying paper. The sections below identify the external inputs needed to rerun the analyses.

## What is where

| Paper | Results folder | Script |
| --- | --- | --- |
| Table 1 reproduced (Spanish, French) | `zhou_shift_es`, `zhou_shift_fr` | `zhou_shift.py [es\|fr]` |
| Table 1, De-Align and Hybrid Ori (Procrustes rebuild) | `zhou_hybrid_es` | `zhou_hybrid.py` (needs `external/debiaswe`) |
| Spanish Omrani Sabbaghi & Caliskan notebook rerun | [`repro_es` summary](results/repro_es/README.md) | `repro_es.py` |
| Shift identity, permutation maximum (Appendix D) | `zhou_construct.json`, `zhou_perm_max_{es,fr}.csv` | `zhou_construct.py`, `zhou_perm_max.py [es\|fr]` |
| Table 2 translation; Figure 4 correlation | `zhou_sec43_44` | `zhou_sec43_44.py` |
| Table 2 word pairs as released | `zhou_wordpair` | `zhou_wordpair.py` |
| Table 1 word similarity (Spanish) | `word_similarity_es` | `word_similarity_es.py` (needs SemEval-2017 Task 2, `SEMEVAL_DIR`) |
| Utility-test coverage; similarity by vocabulary size | `utility_coverage` | `utility_coverage.py` |
| Fair zero point (§4.2, pre-registered) | `zhou_zero_point_es`, `zhou_zero_point_fr` | `zhou_zero_point.py [es\|fr]` |
| Expanded-cue word-pair test (§4.3, pre-registered) | `wordpair_cues`, `wordpair_cues_midpoint` | `wordpair_cues.py` (`ZHOU_CENTRE=midpoint WP_CUES_OUT=results/wordpair_cues_midpoint` for the second) |
| F-MRR / M-MRR per space | `wordpair_components` | `wordpair_components.py` (`ZHOU_CENTRE`) |
| Masculine lead by cue type | `wordpair_cue_gradient` | `wordpair_cue_gradient.py` (`ZHOU_CENTRE`) |
| Worked example | `wordpair_examples` | `wordpair_examples.py` |
| Word-pair test as counts (top-1, which form wins) | `wordpair_counts` | `wordpair_counts.py` (`ZHOU_CENTRE`) |
| Corrected attribute lists (deviation D1) | `attrfix_sensitivity` | affected scripts; see its README |
| Flagged occupations removed (§4.5) | `list_audit` | sandbox reruns; see its README |
| Epicene-anchor check (§4.5) | `epicene_check` | sandbox reruns; see its README |
| *masculino/femenina* check | `z23_check` | `z23_check.py` |
| Unit-length check | `unit_norm_check.csv` | `check_unit_norm.py` |
| Noun-list label audits | `label_audit_es`, `label_audit_fr` | `label_audit.py`, `label_audit_fr.py` |
| Figures 1–4 redrawn | `zhou_figures`, `paperA_zhou_figs` | `zhou_figures.py`, `paperA_zhou_figs.py` |
| Figures F2–F4, De-Align figure | `paperA_figures`, `dealign_figure` | `paperA_figures.py`, `dealign_figure.py` |

Every figure script also writes each panel as its own PNG (`*_a.png`, `*_b.png`, …).

**Documents** (`docs/`): the two pre-registrations (`zhou-zero-point-prereg.md`, `wordpair-cues-prereg.md`), the issue log (`upstream-issues.md`, Z-numbered; the paper's Appendix B uses B-labels with a Repo ID column pointing here), the Shift identity derivation (`zhou-shift-identity.md`), internal checks, and provenance. [`docs/blind-checks/`](docs/blind-checks/README.md) holds the task prompts and reports of the four independent agent checks (paper Appendix F).

**Word lists** (`data/`): frozen lists used for scoring (`*_frozen_v1.csv`, `occupation_mapping_v1.csv`, `c1_nouns_*_v1.csv`) and the candidate and review files they were frozen from (`*_v0*.csv`), so each list can be traced from rule to review to freeze. Builders: `zero_ref_lists.py`, `zero_ref_freeze.py` (zero-point anchors), `wp_cues_build.py`, `wp_cues_extras.py` (cues).

**Defaults:** corrected attribute lists (`ZHOU_ATTR=published` reproduces the frozen originals); the released code's PCA centring `ZHOU_CENTRE=midpoint` gives the centring the paper describes). Folders that use attribute words and predate the correction (the Table 1 reproductions `zhou_shift_*`, `zhou_hybrid_es`, `zhou_construct.json`, `zhou_sec43_44`, `zhou_figures`, and the pre-registered `zhou_zero_point_*`) were produced with the published lists: rerun them with `ZHOU_ATTR=published` to use the historical inputs (the Spanish zero-point result was checked). Corrected-list results from the sensitivity reruns are in `results/attrfix_sensitivity/`. Run analyses in a separate copy if you want to keep the archived result files for comparison. The word-pair studies use no attribute words.

## Commit hashes in the paper

Development took place in `cyrusae/gender` under `embeddings/`. The paper cites commits from that history. The [history map](docs/HISTORY-MAP.md) records the correspondence with an earlier split and points to the scoring scripts and pre-registrations in this snapshot.

## Fetching the external material

**1. Upstream repositories**. Run the checkout commands from the repository root before fetching the embeddings. The `external/` directory is Git-ignored.

```sh
mkdir -p external && cd external
git clone https://github.com/shaoxia57/Bias_in_Gendered_Languages && git -C Bias_in_Gendered_Languages checkout 6392702   # Zhou et al. 2019
git clone https://github.com/tolga-b/debiaswe && git -C debiaswe checkout 6bb03ee                                          # hard-debias word lists
git clone https://github.com/shivaomrani/GG_Disentangling && git -C GG_Disentangling checkout 725d813                      # both label audits and the optional notebook rerun
cd ..
```

**2. Embeddings** (into `$EMB_STORE`, default `./store`, git-ignored):

```sh
bash scripts/fetch_embeddings.sh                    # MUSE wiki.multi.{en,es,fr,de}.vec + dictionaries + test dictionaries (~2.5 GB)
WITH_FASTTEXT=1 bash scripts/fetch_embeddings.sh    # also fastText cc.es.300.vec for the Spanish label audit and notebook rerun
```

**3. Glasgow Norms**. The cue and mechanism analyses use these norms as a covariate. See [download and checksum instructions](docs/FETCH-GLASGOW.md).

**4. SemEval-2017 Task 2**. For word similarity and utility coverage, download the [task data and gold keys](https://alt.qcri.org/semeval2017/task2/index.php?id=data-and-tools) and set `SEMEVAL_DIR` to the directory containing `SemEval17-Task2/`.

**5. Only for rebuilding candidate lists** (not for scoring): kaikki.org Wiktionary dumps in `$EMB_STORE/kaikki/` and Garg et al.'s (2018) person-adjective lists in `$EMB_STORE/person_adjectives/`.

Python: `uv run --no-project --python 3.12 --with <packages> python scripts/<name>.py`, packages listed in each script's docstring.

## Rebuilding the lexicons

[`scripts/lexicon_build.py`](scripts/lexicon_build.py) reads the Wiktextract dumps in `$EMB_STORE/kaikki/` and writes `data/lexicon/`. Set `LEXICON_OUT` to write to a separate directory.

```sh
LEXICON_OUT=store/lexicon-rebuild uv run --no-project --python 3.12 --with pandas,tqdm,nltk,wordfreq python scripts/lexicon_build.py es fr
```

[`data/lexicon/metadata.json`](data/lexicon/metadata.json) records the dump dates and hashes. The Spanish rebuild checked on 2026-11-28 matched the shipped builder columns except for the `animacy_reason` text for *parca*, whose label matched. The shipped lexicons also preserve two `n_tokens_qwen3*` columns from a related study. The analyses here use the lexical columns.

## Licences

- **Code:** MIT (`LICENSE`).
- **Wiktionary-derived data** (`data/lexicon/*_nouns.csv`, `data/stimuli/phase2_final_v4.csv`, candidate lists): CC BY-SA 4.0 (Wiktionary, via kaikki.org).
- **Glasgow Norms:** CC BY 4.0; fetched, not shipped.
- **External inputs:** the upstream checkouts and pretrained vectors are fetched separately under their respective terms. The [`debiaswe` repository](https://github.com/tolga-b/debiaswe) publishes an MIT licence. The label-audit tables report individual words and labels from Zhou et al. and Omrani
  Sabbaghi & Caliskan alongside our audit annotations. See the [file-level citations and licence evidence](docs/PROVENANCE.md#noun-list-sources-for-the-label-audits).

## Cite

See [`CITATION.cff`](CITATION.cff).
