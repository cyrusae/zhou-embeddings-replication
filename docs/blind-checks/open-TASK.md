# Independent reproduction: Zhou et al. (2019)

Please try to reproduce this paper from its released code and report what you find. Work it out
yourself: there are no notes from anyone else in this folder, on purpose, and you shouldn't go
looking for any.

## Materials (all in this folder)

- `zhou2019_arxiv1909.02224.pdf`: Zhou, Shi, Zhao, Huang, Chen, Cotterell, Chang (2019),
  "Examining Gender Bias in Languages with Grammatical Gender", EMNLP-IJCNLP 2019.
- `zhou_repo/`: the authors' released code and word lists
  (https://github.com/shaoxia57/Bias_in_Gendered_Languages, commit 6392702). Main file
  `bias_emnlp19.ipynb`, with its saved outputs.
- `data/wiki.multi.{en,es,fr}.vec`: MUSE aligned fastText vectors. `data/dictionaries/`: MUSE
  bilingual dictionaries (full and the 5000–6500 test splits). Any other intermediate file the
  notebook loads that isn't here was not released.

## What to do

Read the paper, read the code, and rerun or rebuild whatever you can. For each reported result
(each table, figure and numbered claim), decide whether it reproduces, and whether the analysis
behind it actually supports what the paper says it shows. Note anything that looks wrong or
doubtful: in the code, in how the code relates to the paper, in the statistics, in the test
design, or in the data. Also note what holds up.

## What to deliver (write to `REPORT.md` in this folder)

- A section per reported result: what you did, what you got, and a verdict (REPRODUCES / PARTLY /
  DOESN'T / CAN'T TELL FROM THE RELEASE).
- A list of every issue you found, each with: where (paper section, table or equation; notebook
  cell index, 0-based, and line), what it is, how much it matters to the paper's conclusions, and
  how sure you are (checked in code or by computation vs inferred).
- The scripts you wrote and their output. Say plainly what you couldn't run or determine.

Rules: don't contact anyone; don't use material outside this folder except to install standard
Python packages; don't modify `zhou_repo/` in place (work on copies).
