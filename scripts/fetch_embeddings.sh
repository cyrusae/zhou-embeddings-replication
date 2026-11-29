#!/usr/bin/env bash
# Download the pretrained embeddings both upstream repos need, onto the store (not the repo),
# then link them where each notebook expects them.
#   Zhou et al. 2019: MUSE aligned fastText Wikipedia vectors wiki.multi.{en,es,fr,de}.vec
#                     + MUSE bilingual dictionaries (en-es, es-en, es-fr, en-fr, fr-en)
#                     + MUSE test dictionaries {src}-{tgt}.5000-6500.txt (translation test, Table 2)
#   Optional (WITH_FASTTEXT=1): fastText Common Crawl cc.es.300.vec for the Spanish label audit
#                     and notebook rerun, via the GG_Disentangling layout
# Resumable (curl -C -). Sizes: MUSE ~0.63 GB each; cc ~1.3 GB gzipped, ~4.5 GB unzipped each.
# Store location: $EMB_STORE (default ./store, git-ignored); layout matches scripts/paths.py.
set -euo pipefail
STORE=${EMB_STORE:-store}
ROOT=$(cd "$(dirname "$0")/.." && pwd)
EXT="$ROOT/external"
if [[ ! -d "$EXT/Bias_in_Gendered_Languages" ]]; then
  echo "Missing external/Bias_in_Gendered_Languages. Follow the checkout instructions in README.md first." >&2
  exit 1
fi
if [[ "${WITH_FASTTEXT:-0}" == 1 && ! -d "$EXT/GG_Disentangling" ]]; then
  echo "Missing external/GG_Disentangling. Follow the checkout instructions in README.md first." >&2
  exit 1
fi
mkdir -p "$STORE/muse/dictionaries" "$STORE/fasttext_cc"
get() { curl -sSfL --retry 5 -C - -o "$2" "$1"; echo "got $(basename "$2") $(du -h "$2" | cut -f1)"; }

for l in en es fr de; do
  get "https://dl.fbaipublicfiles.com/arrival/vectors/wiki.multi.$l.vec" "$STORE/muse/wiki.multi.$l.vec"
done
for d in en-es es-en es-fr en-fr fr-en; do
  get "https://dl.fbaipublicfiles.com/arrival/dictionaries/$d.txt" "$STORE/muse/dictionaries/$d.txt"
  get "https://dl.fbaipublicfiles.com/arrival/dictionaries/$d.5000-6500.txt" "$STORE/muse/dictionaries/$d.5000-6500.txt"
done
for l in $([ "${WITH_FASTTEXT:-0}" = 1 ] && echo es); do
  f="$STORE/fasttext_cc/cc.$l.300.vec"
  [ -s "$f" ] && { echo "have $(basename "$f")"; continue; }
  get "https://dl.fbaipublicfiles.com/fasttext/vectors-crawl/cc.$l.300.vec.gz" "$f.gz"
  gunzip -c "$f.gz" > "$f.part" && mv "$f.part" "$f" && rm "$f.gz"
  echo "unzipped $(basename "$f") $(du -h "$f" | cut -f1)"
done
checksum_inputs=("$STORE"/muse/*.vec "$STORE"/muse/dictionaries/*.txt)
for vector in "$STORE"/fasttext_cc/*.vec; do
  if [[ -f "$vector" ]]; then checksum_inputs+=("$vector"); fi
done
shasum -a 256 "${checksum_inputs[@]}" > "$STORE/SHA256SUMS"

# links where the notebooks look (Zhou: ./data/wiki.multi.xx.vec.txt and ./en-es.txt etc.)
# The store path is made absolute so the links resolve from any working directory.
ABS=$(cd "$STORE" && pwd)
Z="$EXT/Bias_in_Gendered_Languages"; mkdir -p "$Z/data"
for l in en es fr de; do ln -sf "$ABS/muse/wiki.multi.$l.vec" "$Z/data/wiki.multi.$l.vec.txt"; done
for d in en-es es-en es-fr; do ln -sf "$ABS/muse/dictionaries/$d.txt" "$Z/$d.txt"; done
if [[ -d "$EXT/GG_Disentangling" && -s "$ABS/fasttext_cc/cc.es.300.vec" ]]; then
  mkdir -p "$EXT/GG_Disentangling/data"
  ln -sf "$ABS/fasttext_cc/cc.es.300.vec" "$EXT/GG_Disentangling/data/cc.es.300.vec"
fi
echo "=== EMBEDDINGS done"
