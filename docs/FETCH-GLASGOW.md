# Glasgow Norms

The full norms file is not redistributed here. `data/wp_cues_frozen_v1.csv` does carry the GEND rating for each cue word that has one (column `glasgow_gend`), under the norms' CC BY 4.0 licence.

The word-pair cue and mechanism analyses read `glasgow_norms_scott2019.csv` from the Glasgow Norms
(Scott, Keitel, Becirspahic, Yao & Sereno 2019, Behavior Research Methods).

Put the file at `$EMB_STORE/glasgow/glasgow_norms_scott2019.csv` (default `store/glasgow/`; see
`scripts/paths.py`, `glasgow_csv()`).

Expected file: 814,379 bytes, sha256
`30d7776eed9219767f8a6aabdf95d7120cd050ddeab431acef13d435807bbc39`.

The CSV is Electronic Supplementary Material 2 of the article (DOI `10.3758/s13428-018-1099-3`,
CC BY 4.0). From the repository root, download and check it with:

```sh
glasgow_dir="${EMB_STORE:-store}/glasgow"
mkdir -p "$glasgow_dir"
curl -fL -o "$glasgow_dir/glasgow_norms_scott2019.csv" \
  "https://static-content.springer.com/esm/art%3A10.3758%2Fs13428-018-1099-3/MediaObjects/13428_2018_1099_MOESM2_ESM.csv"
shasum -a 256 "$glasgow_dir/glasgow_norms_scott2019.csv"
```

The download matched the recorded checksum on 2026-11-11.
