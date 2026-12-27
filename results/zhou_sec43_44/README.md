# zhou_sec43_44

Reproduction of Zhou et al.'s §4.3 word translation (Table 2 top rows) and §4.4 Spearman correlation.

- Design and results: `docs/upstream-issues.md (Z18, Z25)`
- Produced by: `scripts/zhou_sec43_44.py` (see the script's docstring)
- Files: `correlation.csv`, `per_occupation.csv`, `translation.csv`

## B15 check: where Table 2's translation "gain" comes from (exploratory, v0.3.0)

`scripts/b15_decomposition.py` → `b15_decomposition.csv` (monorepo commit d4ce646, script and results committed
together). Zhou et al. compare word translation (P@1, original MUSE space, cosine nearest neighbour) with 200k
target candidates against 50k. At 50k, queries whose gold translations fall outside the first 50k target words
are dropped, so the two numbers are on different query sets. Scoring the 200k candidates on the 50k query set
splits the difference:

| Pair | 200k cand., all queries | 200k cand., 50k query set | 50k cand. |
|---|---|---|---|
| EN→ES | 79.20 (n = 1,500) | 79.62 (n = 1,487) | 80.70 (n = 1,487) |
| EN→FR | 78.20 (n = 1,500) | 78.76 (n = 1,488) | 79.91 (n = 1,488) |

About a third of the gain is the dropped queries and two thirds the smaller candidate set; neither is an
improvement in the alignment.
