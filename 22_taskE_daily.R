# File ownership

The single rule that prevents merge conflicts: **never edit a file you do not own on a
day the owner is also working.** The split below is by file, not by task, precisely so
that "we'll both look at Table 1" cannot happen.

| File | Owner | Notes |
|---|---|---|
| `CLAUDE.md` | joint | Change only by agreement |
| `R/00_setup.R` | joint | Schema and constants. Frozen after week 1 |
| `R/01_download.R` | joint | Frozen after week 1 |
| `R/02_build_curves.R` | joint | Frozen after week 1 |
| `R/03_semi_panel.R` | joint | Frozen after week 1 |
| `R/10_taskA_table3.R` | A | |
| `R/11_novelty1_breaks.R` | A | |
| `R/12_novelty2_components.R` | A | |
| `R/20_taskB_event.R` | B | |
| `R/21_taskC_bootstrap.R` | B | |
| `R/22_taskE_daily.R` | B | |
| `R/90_novelty5_altmodel.R` | joint | Final phase, pair on it |
| `docs/decisions_log.md` | both | One bullet per line, initialled |
| `data/raw/cbo_vintages_manual.csv` | A | Commit once, then never touch |
| `data/raw/ib_forecasts.csv` | B | Commit once, then never touch |

## Division of labour, and why it balances

**A - time series.** Task A, Novelties 1 and 2, CBO vintage collection. Tedious but
certain: public data, no walls, guaranteed to produce output. Because it is guaranteed,
A also owns the paper skeleton.

**B - event study.** Tasks B, C, E, Novelties 3 and 4, plus ALL correspondence: the
four-question email to the authors, chasing Hazell & Hobler, hunting PredictIt. Less
tedious but riskier - two of these may hit walls, and B's real deliverable might end up
being a well-documented account of why they could not be done. That is a legitimate
contribution, not a failure.

## Cross-review

Before the write-up, each of you reads the other's scripts end to end. A replication in
which neither author read the other's code is not really a replication.
