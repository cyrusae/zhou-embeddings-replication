# Provenance of copied files

This repository was cut from the `embeddings/` directory of the research monorepo `cyrusae/gender`.
Its HEAD was `39ef36a` at the time of the 2026-11-10 copy. See the [history map](HISTORY-MAP.md).

- `data/lexicon/es_nouns.csv`: built by the monorepo's `gbleed lexicon` from the Wiktionary (kaikki.org)
  Spanish dump, dump file mtime 2026-10-03 10:55:01 UTC, dump sha256
  7b23a5dc004a47b63edc2e79a34b246bbf59d1a3067a1843a5c554c0e252b97c; built 2026-10-06; 54,508 lemmas.
  Monorepo commit that last changed the lexicon code/metadata: 8f2a70e (2026-11-08). Copy sha256
  f2e3d1855fb7e6a534287fb8c11236c87d16c674d5d36483b824b1eca5a36b41. Derived from Wiktionary, CC BY-SA 4.0.
- `data/lexicon/fr_nouns.csv`: built by `gbleed lexicon` from the kaikki.org French dump, dump file mtime
  2026-11-08 23:29:46 UTC, dump sha256 9053b1845fb3e045fa1fbe3f749122fa43e21b49bfa741cadd50255ae6ca0126;
  built 2026-11-09; 38,583 lemmas. Monorepo commit 8f2a70e (2026-11-08, "French Wiktionary lexicon").
  Copy sha256 74d827a66ccb2ad5b2a69df21c17c55e5ccc2b7a8bd4075d6e32e2c9f7d1615e. Derived from Wiktionary,
  CC BY-SA 4.0.
- `scripts/lexicon_build.py` came from `src/gbleed/lexicon.py` on 2026-11-28 and uses this
  release's path helper. See [lexicon regeneration](../README.md#rebuilding-the-lexicons) and the
  [dump metadata](../data/lexicon/metadata.json).
- [`docs/blind-checks/`](blind-checks/README.md) preserves the prompts and reports from the four
  independent runs on 2026-11-08 and 2026-11-11. Its index records the upstream inputs and the
  changes made to notebook links.
- `scripts/_wordnet.py`: vendored from monorepo `src/gbleed/lexicon.py` (function `_wordnet`, lines
  222-233, monorepo commit 8f2a70e). See the file header.

## Noun-list sources for the label audits

The `list` column in the [Spanish](../results/label_audit_es/word_labels.csv) and
[French](../results/label_audit_fr/word_labels.csv) audit CSVs identifies the upstream list.
The scripts trim whitespace, remove empty entries and deduplicate within each source and gender
label, preserving the order of first occurrence. Each distinct upstream word and label remains in
the corresponding CSV. The audit adds comparisons with the local Wiktionary lexicons and spelling
and animacy annotations. The JSON summaries also contain selected word-level examples.

| `list` | Cite the paper and the matching source files | Spanish source files | French source files |
| --- | --- | --- | --- |
| `zhou2019` | [Zhou et al. (2019)](https://doi.org/10.18653/v1/D19-1531), `Bias_in_Gendered_Languages` at `6392702` | [Masculine](https://github.com/shaoxia57/Bias_in_Gendered_Languages/blob/63927020d3fa02f05096d757abef419d32848591/masculine_nouns_es), [feminine](https://github.com/shaoxia57/Bias_in_Gendered_Languages/blob/63927020d3fa02f05096d757abef419d32848591/feminine_nouns_es) | [Masculine](https://github.com/shaoxia57/Bias_in_Gendered_Languages/blob/63927020d3fa02f05096d757abef419d32848591/masculine_nouns_fr), [feminine](https://github.com/shaoxia57/Bias_in_Gendered_Languages/blob/63927020d3fa02f05096d757abef419d32848591/feminine_nouns_fr) |
| `omrani2022` | [Omrani Sabbaghi & Caliskan (2022)](https://doi.org/10.1145/3514094.3534176), `GG_Disentangling` at `725d813` | [Masculine](https://github.com/shivaomrani/GG_Disentangling/blob/725d81329226dc5943c06baba803985282fb397d/data/nouns/es-masc-v2.txt), [feminine](https://github.com/shivaomrani/GG_Disentangling/blob/725d81329226dc5943c06baba803985282fb397d/data/nouns/es-fem-v2.txt) | [Masculine](https://github.com/shivaomrani/GG_Disentangling/blob/725d81329226dc5943c06baba803985282fb397d/data/nouns/fr-masc-v2.txt), [feminine](https://github.com/shivaomrani/GG_Disentangling/blob/725d81329226dc5943c06baba803985282fb397d/data/nouns/fr-fem-v2.txt) |

For the audit annotations, credit English Wiktionary contributors and Tatu Ylonen's
Wiktextract. The [lexicon metadata](../data/lexicon/metadata.json) identifies the two Kaikki.org
dumps. [English Wiktionary](https://en.wiktionary.org/) · [Kaikki.org](https://kaikki.org/) ·
[Ylonen (2022)](https://aclanthology.org/2022.lrec-1.140/)

### Licence evidence

- **Zhou et al.** The paper describes collecting common nouns for each gender without naming a
  source corpus for those lists. The pinned repository tree and README contain no licence notice
  for those files. The ACL Anthology's CC BY 4.0 terms cover the paper hosted there. The separate
  list files have no verified CC BY-SA-compatible licence. [Paper §2.1](https://aclanthology.org/D19-1531.pdf) ·
  [Pinned repository](https://github.com/shaoxia57/Bias_in_Gendered_Languages/tree/63927020d3fa02f05096d757abef419d32848591) ·
  [ACL terms](https://aclanthology.org/faq/copyright/)
- **Omrani Sabbaghi & Caliskan.** Section 4.1 credits the Universal Dependencies (UD) training
  sets Spanish AnCora (Taulé, Martí & Recasens, 2008) and French GSD (Guillaume, de Marneffe &
  Perrier, 2019). It describes filtering with Zmigrod et al.'s animate noun lists and Open
  Multilingual WordNet. French GSD is CC BY-SA 4.0. Spanish AnCora moved to CC BY 4.0 in UD v2.9.
  Those treebank terms permit reuse in a CC BY-SA 4.0 adaptation with attribution. The paper
  gives no treebank release number and the pinned repository has no licence notice for its
  processed lists, so the treebank terms alone do not establish the terms of those files.
  [Paper §4.1](https://arxiv.org/html/2206.01691#S4.SS1) ·
  [Spanish AnCora](https://universaldependencies.org/treebanks/es_ancora/index.html) ·
  [AnCora release history](https://github.com/UniversalDependencies/UD_Spanish-AnCora#history) ·
  [French GSD](https://universaldependencies.org/treebanks/fr_gsd/index.html) ·
  [Taulé et al. (2008)](https://aclanthology.org/L08-1222/) ·
  [Guillaume et al. (2019)](https://hal.inria.fr/hal-02267418) ·
  [Zmigrod et al. (2019)](https://aclanthology.org/P19-1161/) ·
  [Pinned repository](https://github.com/shivaomrani/GG_Disentangling/tree/725d81329226dc5943c06baba803985282fb397d)

The CC BY-SA 4.0 notice for Wiktionary-derived data applies to that material. Reuse of the source
lists as compilations may require separate permission. [Creative Commons guidance on databases](https://creativecommons.org/faq/#data) ·
[U.S. Copyright Office guidance on compilations](https://www.copyright.gov/register/tx-databases.html)
