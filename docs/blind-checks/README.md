# Independent agent checks of the Zhou et al. (2019) reproduction

Unedited task prompts and reports from four AI coding-agent runs (paper Appendix F; summary of what held
up there). Each agent worked in a fresh folder containing only the paper PDF, the upstream repository
(shaoxia57/Bias_in_Gendered_Languages, commit 6392702) and the MUSE vectors; none had access to our
results, code, or issue log.

| Run | Task | Model | Date | Report |
|---|---|---|---|---|
| Targeted check | `targeted-TASK.md`: confirm, refute or narrow three named claims (paper B1, B2, B11) | Claude Sonnet 5.5 | 2026-11-08 | `targeted-REPORT-claude-sonnet.md` |
| Targeted check | same | Gemini 3.8 Flash | 2026-11-08 | `targeted-REPORT-gemini-flash.md` |
| Open-ended reproduction | `open-TASK.md`: reproduce the paper, report what you find; no claims named | Claude Sonnet 5.5 | 2026-11-11 | `open-REPORT-claude-sonnet.md` |
| Open-ended reproduction | same | Gemini 3.8 Flash | 2026-11-11 | `open-REPORT-gemini-flash.md` |

The task prompts were drafted by Claude Opus 5.5 (the agent assisting the main project). The reports are
reproduced verbatim, except that links to the agent's local copy of the notebook were replaced with links
to the same notebook on GitHub. They contain claims we later checked and rejected; the paper's Appendix F
lists which held up. `docs/upstream-issues.md` gives the evidence for each issue.
