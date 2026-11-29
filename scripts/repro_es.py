"""Rerun Omrani Sabbaghi & Caliskan's Spanish notebook in a scratch copy.

The 2026-11-08 run was done by hand with the same steps. This script executes `main.ipynb`
from external/GG_Disentangling (commit 725d813) as released, using its Spanish default.
The executed copy goes to $EMB_STORE/repro_es/ (default store/repro_es/).
See results/repro_es/README.md for setup and the original numerical comparison.

    uv run --no-project --python 3.12 --with numpy,scipy,scikit-learn,pandas,openpyxl,statsmodels,\
matplotlib,nbconvert,ipykernel python scripts/repro_es.py
"""

import json
import shutil
import subprocess
from pathlib import Path
from tempfile import TemporaryDirectory

import paths

ROOT = Path(__file__).resolve().parents[1]
SRC = ROOT / "external/GG_Disentangling"
OUT = paths.STORE / "repro_es"


def main() -> None:
    if not (SRC / "main.ipynb").is_file():
        raise SystemExit("Missing external/GG_Disentangling/main.ipynb. See results/repro_es/README.md.")
    if not (SRC / "data/cc.es.300.vec").is_file():
        raise SystemExit("Missing Spanish fastText vectors. Run WITH_FASTTEXT=1 bash scripts/fetch_embeddings.sh.")

    OUT.mkdir(parents=True, exist_ok=True)
    destination = OUT / "main_es_executed.ipynb"
    with TemporaryDirectory(dir=OUT) as temp:
        work = Path(temp) / "work"
        shutil.copytree(SRC, work, symlinks=True, ignore=shutil.ignore_patterns(".git", "__pycache__"))
        cells = json.loads((work / "main.ipynb").read_text(encoding="utf-8"))["cells"]
        if not any('lang = "es"' in "".join(cell["source"]) for cell in cells):
            raise SystemExit('Expected the upstream notebook to use lang = "es".')

        subprocess.run(["jupyter", "nbconvert", "--to", "notebook", "--execute", "main.ipynb",
                        "--ExecutePreprocessor.timeout=-1", "--output", "executed.ipynb"],
                       cwd=work, check=True)  # fmt: skip
        (work / "executed.ipynb").replace(destination)
    print(f"Executed notebook saved to {destination}", flush=True)


if __name__ == "__main__":
    main()
