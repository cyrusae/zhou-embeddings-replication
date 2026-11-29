# Reproduction: Omrani Sabbaghi & Caliskan (2022) notebook, Spanish (2026-11-08)

We ran the upstream [Spanish notebook](https://github.com/shivaomrani/GG_Disentangling/blob/725d813/main.ipynb)
with its default `lang = "es"` and the Spanish fastText Common Crawl vectors (`cc.es.300.vec`).
The run used Python 3.12 and unpinned dependencies on a Mac CPU and took about 20 minutes.

To rerun from the repository root, follow the [external setup](../../README.md#fetching-the-external-material)
for `GG_Disentangling` at `725d813`, including the `WITH_FASTTEXT=1` download, then run:

```sh
uv run --no-project --python 3.12 --with numpy,scipy,scikit-learn,pandas,openpyxl,statsmodels,matplotlib,nbconvert,ipykernel python scripts/repro_es.py
```

The runner executes a scratch copy and saves the notebook to `$EMB_STORE/repro_es/main_es_executed.ipynb`
(`store/repro_es/` by default). This release preserves the comparison below.

| output | upstream saved | rerun |
|---|---|---|
| nouns in vocabulary (m / f) | 5,381 / 4,837 | same |
| SVC accuracy train / held-out | 0.9923 / 0.9850 | same |
| Gonen same- / different-gender similarity | 0.4958 / 0.3701 | same |
| SC-GG-WEAT masculine nouns, mean d before → after | 0.839 → −0.244 | 0.839 → −0.247 |
| masculine nouns weakened | 998/1000 | 998/1000 |
| SC-GG-WEAT feminine nouns, mean d before → after | −0.902 → −0.294 | −0.902 → −0.296 |
| feminine nouns weakened | 969/1000 | 968/1000 |
| ValNorm r before / after removal | 0.807 / 0.818 | same |

Everything before the removal step matches exactly. After removal the numbers differ in the third
decimal: the iterative removal refits LinearSVC (no random_state) each round and the WEAT nulls are
permutation-based, so small run-to-run variation is expected. Reproduces.
