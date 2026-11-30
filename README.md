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

**Defaults:** corrected attribute lists (`ZHOU_ATTR=published` reproduces the frozen originals); the released code's PCA centring (`ZHOU_CENTRE=midpoint` gives the centring the paper describes). Folders that use attribute words and predate the correction (the Table 1 reproductions `zhou_shift_*`, `zhou_hybrid_es`, `zhou_construct.json`, `zhou_sec43_44`, `zhou_figures`, and the pre-registered `zhou_zero_point_*`) were produced with the published lists: rerun them with `ZHOU_ATTR=published` to use the historical inputs (the Spanish zero-point result was checked). Corrected-list results from the sensitivity reruns are in `results/attrfix_sensitivity/`. Run analyses in a separate copy if you want to keep the archived result files for comparison. The word-pair studies use no attribute words.

## Commit hashes in the paper

Development took place in `cyrusae/gender` under `embeddings/`. The paper cites commits from that history. The [history map](docs/HISTORY-MAP.md) records the correspondence with an earlier split and points to the scoring scripts and pre-registrations in this snapshot. Documents that the issue log cites but this release does not include link to the monorepo at commit `578440b`.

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

- **Code:** MIT ([`LICENSE`](LICENSE)).
- **Data, results and documents** (`data/`, `results/`, `docs/`): CC BY-SA 4.0, because the word lists are built from Wiktionary (via kaikki.org) and carry `wordfreq` frequencies, both CC BY-SA 4.0. The exceptions below are not covered by this licence.
- **Third-party word lists, not covered by this licence:**
  - `results/label_audit_es/word_labels.csv`, `results/label_audit_fr/word_labels.csv` and the word examples in their `summary.json` files reproduce the Spanish and French noun lists of Zhou et al. (2019) and Omrani Sabbaghi & Caliskan (2022). Both upstream repositories publish these lists without a licence; see the [licence evidence](docs/PROVENANCE.md#licence-evidence).
  - The `wb_score_1990` column of `data/wp_cues_frozen_v1.csv` holds Williams & Best (1990) adjective scores as compiled by Garg et al. (2018), whose repository also has no licence.
  - Other result tables name individual words from these lists where a result needs them.

  They are included so the audits and analyses can be checked. Reuse beyond that may need permission from the original authors.
- **Glasgow Norms:** the `glasgow_gend` column of `data/wp_cues_frozen_v1.csv` reproduces GEND ratings for the cue words from Scott et al. (2019), CC BY 4.0. The full norms file is fetched, not shipped ([instructions](docs/FETCH-GLASGOW.md)).
- **Labour statistics** (`data/occupation_mapping_v1.csv`): `bls_pct_women` is from the US Bureau of Labor Statistics, Current Population Survey annual averages, Table 11 (US government work, public domain). `eu27_pct_women`, `es_pct_women` and `fr_pct_women` are from Eurostat, EU Labour Force Survey, employed persons by occupation at ISCO-08 two-digit level (`lfsa_egai2d`), 2024, reused with attribution under the European Commission's reuse policy.
- **External inputs:** the upstream checkouts and pretrained vectors are fetched separately under their own terms. The [`debiaswe` repository](https://github.com/tolga-b/debiaswe) publishes an MIT licence; the MUSE repository and dictionaries are CC BY-NC 4.0. See the [file-level citations and licence evidence](docs/PROVENANCE.md#noun-list-sources-for-the-label-audits).

## Data sources

Cite these if you reuse the corresponding inputs. Full entries are in [`CITATION.cff`](CITATION.cff).

- **Original study and code:** Zhou, Shi, Zhao, Huang, Chen, Cotterell & Chang (2019), *Examining Gender Bias in Languages with Grammatical Gender*, EMNLP-IJCNLP. https://doi.org/10.18653/v1/D19-1531
- **Noun lists and notebook (label audits, rerun):** Omrani Sabbaghi & Caliskan (2022), *Measuring Gender Bias in Word Embeddings of Gendered Languages Requires Disentangling Grammatical Gender Signals*, AIES. https://doi.org/10.1145/3514094.3534176
- **Aligned embeddings and dictionaries:** Conneau, Lample, Ranzato, Denoyer & Jégou (2018), *Word Translation Without Parallel Data*, ICLR. https://arxiv.org/abs/1710.04087
- **fastText vectors:** Bojanowski, Grave, Joulin & Mikolov (2017), *Enriching Word Vectors with Subword Information*, TACL 5. https://doi.org/10.1162/tacl_a_00051; Grave, Bojanowski, Gupta, Joulin & Mikolov (2018), *Learning Word Vectors for 157 Languages*, LREC. https://aclanthology.org/L18-1550/
- **Hard-debias word lists:** Bolukbasi, Chang, Zou, Saligrama & Kalai (2016), *Man is to Computer Programmer as Woman is to Homemaker? Debiasing Word Embeddings*, NeurIPS. https://arxiv.org/abs/1607.06520
- **Lexicons:** English Wiktionary contributors, via Ylonen (2022), *Wiktextract: Wiktionary as Machine-Readable Structured Data*, LREC. https://aclanthology.org/2022.lrec-1.140/
- **Word frequencies:** Speer (2022), *wordfreq* v3.0. https://doi.org/10.5281/zenodo.7199437
- **Animacy:** Miller (1995), *WordNet: A Lexical Database for English*, Communications of the ACM 38(11). https://doi.org/10.1145/219717.219748, accessed through NLTK (Bird, Klein & Loper 2009, *Natural Language Processing with Python*, O'Reilly).
- **Glasgow Norms:** Scott, Keitel, Becirspahic, Yao & Sereno (2019), *The Glasgow Norms: Ratings of 5,500 Words on Nine Scales*, Behavior Research Methods 51. https://doi.org/10.3758/s13428-018-1099-3
- **Cue adjectives and stereotype scores:** Garg, Schiebinger, Jurafsky & Zou (2018), *Word Embeddings Quantify 100 Years of Gender and Ethnic Stereotypes*, PNAS 115(16). https://doi.org/10.1073/pnas.1720347115; Williams & Best (1990), *Measuring Sex Stereotypes: A Multination Study* (rev. ed.), Sage.
- **Word similarity:** Camacho-Collados, Pilehvar, Collier & Navigli (2017), *SemEval-2017 Task 2: Multilingual and Cross-lingual Semantic Word Similarity*. https://doi.org/10.18653/v1/S17-2002
- **Occupation shares:** US Bureau of Labor Statistics, *Labor Force Statistics from the Current Population Survey*, annual averages, Table 11; Eurostat, *Employed persons by detailed occupation (ISCO-08 two digit level)*, `lfsa_egai2d`.

## Cite

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24643613.svg)](https://doi.org/10.5281/zenodo.24643613)

Every release is archived on Zenodo under the concept DOI [doi:10.5281/zenodo.24643613](https://doi.org/10.5281/zenodo.24643613), which resolves to the latest version; the Zenodo record lists the DOI for each individual version. Full citation metadata, including the upstream data sources, is in [`CITATION.cff`](CITATION.cff).
