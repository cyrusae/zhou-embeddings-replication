# zhou-embeddings-replication

Code, word lists and results for our reproduction and reanalysis of Zhou et al. (2019),
"Examining Gender Bias in Languages with Grammatical Gender" (EMNLP-IJCNLP 2019;
upstream code: https://github.com/shaoxia57/Bias_in_Gendered_Languages).

This repository contains only what the paper uses. Our wider work on grammatical and social gender in
static embeddings (person nouns, plurals, inanimate nouns, English-default tests) is in
[`cyrusae/gender-embeddings`](https://github.com/cyrusae/gender-embeddings); the files here are
byte-identical copies of the corresponding files there.

## What is where

| Paper | Results folder | Script |
| --- | --- | --- |
| Table 1 reproduced (Spanish, French) | `zhou_shift_es`, `zhou_shift_fr` | `zhou_shift.py [es\|fr]` |
| Table 1, De-Align and Hybrid Ori (Procrustes rebuild) | `zhou_hybrid_es` | `zhou_hybrid.py` (needs `external/debiaswe`) |
| Upstream notebook executed unchanged | `repro_es` | `repro_es.py` |
| Shift identity, permutation maximum (Appendix D) | `zhou_construct.json`, `zhou_perm_max_{es,fr}.csv` | `zhou_construct.py`, `zhou_perm_max.py [es\|fr]` |
| Table 2 translation; Figure 4 correlation | `zhou_sec43_44` | `zhou_sec43_44.py` |
| Table 2 word pairs as released | `zhou_wordpair` | `zhou_wordpair.py` |
| Table 1 word similarity (Spanish) | `word_similarity_es` | `word_similarity_es.py` (needs SemEval-2017 Task 2, `SEMEVAL_DIR`) |
| Utility-test coverage; similarity by vocabulary size | `utility_coverage` | `utility_coverage.py` |
| Fair zero point (§4.2, pre-registered) | `zhou_zero_point_es`, `zhou_zero_point_fr` | `zhou_zero_point.py [es\|fr]` |
| Expanded-cue word-pair test (§4.3, pre-registered) | `wordpair_cues`, `wordpair_cues_midpoint` | `wordpair_cues.py` (`ZHOU_CENTRE=midpoint` for the second) |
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

**Documents** (`docs/`): the two pre-registrations (`zhou-zero-point-prereg.md`,
`wordpair-cues-prereg.md`), the issue log (`upstream-issues.md`, Z-numbered; the paper's Appendix B
uses B-labels with a Repo ID column pointing here), the Shift identity derivation (`zhou-shift-identity.md`),
internal checks, and provenance. `docs/blind-checks/` holds the task prompts and unedited reports of the four independent agent checks (paper Appendix F). `docs/HISTORY-MAP.md` maps the commit hashes cited in the paper.

**Word lists** (`data/`): frozen lists used for scoring (`*_frozen_v1.csv`, `occupation_mapping_v1.csv`,
`c1_nouns_*_v1.csv`) and the candidate and review files they were frozen from (`*_v0*.csv`), so each
list can be traced from rule to review to freeze. Builders: `zero_ref_lists.py`, `zero_ref_freeze.py`
(zero-point anchors), `wp_cues_build.py`, `wp_cues_extras.py` (cues).

**Defaults:** corrected attribute lists (`ZHOU_ATTR=published` reproduces the frozen originals);
the released code's PCA centring (`ZHOU_CENTRE=midpoint` gives the centring the paper describes).
Folders that use attribute words and predate the correction (the Table 1 reproductions `zhou_shift_*`,
`zhou_hybrid_es`, `zhou_construct.json`, `zhou_sec43_44`, `zhou_figures`, and the pre-registered
`zhou_zero_point_*`) were produced with the published lists: rerun them with `ZHOU_ATTR=published` to
reproduce those files exactly (checked for `zhou_zero_point_es`). With the default you get the
corrected-list versions in `attrfix_sensitivity/`. The word-pair studies use no attribute words.

## Commit hashes in the paper

Development took place in a multi-project monorepo (`cyrusae/gender`, folder `embeddings/`), whose
history records the date and order of every step, including that each scoring script and frozen list
was committed before it was run. All hashes in the paper refer to that history.
`docs/HISTORY-MAP.md` maps them to the files here.

## Fetching the external material

Nothing large is in the repository.

**1. Upstream code** (git-ignored; no licence files upstream, so not redistributed):

```sh
mkdir -p external && cd external
git clone https://github.com/shaoxia57/Bias_in_Gendered_Languages && git -C Bias_in_Gendered_Languages checkout 6392702   # Zhou et al. 2019
git clone https://github.com/tolga-b/debiaswe && git -C debiaswe checkout 6bb03ee                                          # Bolukbasi et al. 2016 (zhou_hybrid.py)
git clone https://github.com/shivaomrani/GG_Disentangling && git -C GG_Disentangling checkout 725d813                      # only for the Spanish label audit
cd ..
```

**2. Embeddings** (into `$EMB_STORE`, default `./store`, git-ignored):

```sh
bash scripts/fetch_embeddings.sh                    # MUSE wiki.multi.{en,es,fr,de}.vec + dictionaries + test dictionaries (~2.5 GB)
WITH_FASTTEXT=1 bash scripts/fetch_embeddings.sh    # also fastText cc.es.300.vec, only for the Spanish label audit
```

**3. Glasgow Norms** (not redistributed; used as a covariate in the cue study): see `docs/FETCH-GLASGOW.md`.

**4. SemEval-2017 Task 2** (word similarity only): set `SEMEVAL_DIR` to the unzipped task folder.

**5. Only for rebuilding candidate lists** (not for scoring): kaikki.org Wiktionary dumps in
`$EMB_STORE/kaikki/` and Garg et al.'s (2018) person-adjective lists in `$EMB_STORE/person_adjectives/`.

Python: `uv run --no-project --python 3.12 --with <packages> python scripts/<name>.py`, packages
listed in each script's docstring.

## Licences

- **Code:** MIT (`LICENSE`).
- **Wiktionary-derived data** (`data/lexicon/*_nouns.csv`, `data/stimuli/phase2_final_v4.csv`, candidate lists): CC BY-SA 4.0 (Wiktionary, via kaikki.org).
- **Glasgow Norms:** CC BY 4.0; fetched, not shipped.
- **Upstream code and embeddings** (Zhou et al.; Bolukbasi et al.; Omrani Sabbaghi & Caliskan; MUSE; fastText): not redistributed; use their own terms.

## Cite

See `CITATION.cff`.

- Lexicon regeneration: `scripts/lexicon_build.py` (vendored from the research monorepo's `src/gbleed/lexicon.py`) reads the kaikki.org Wiktionary dumps from `$EMB_STORE/kaikki/` (Wiktextract, Ylonen 2022) and writes `data/lexicon/` (`LEXICON_OUT` to write elsewhere); needs `pandas tqdm nltk wordfreq` (frequencies: wordfreq; animacy: WordNet via NLTK). The shipped lexicons' dump dates and hashes are in `data/lexicon/metadata.json`. Checked 2026-11-28: rebuilding Spanish from the recorded dump reproduces `es_nouns.csv` on all builder columns except one `animacy_reason` string (*parca*; animacy label unchanged). The shipped files also carry two tokenizer columns (`n_tokens_qwen3*`) from the monorepo's LLM work, unused here.
