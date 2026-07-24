# Replicating FEDS 2026-031

Bhatt, Diercks, Eyal & Skaperdas (2026), "The Causal Effect of Debt on Interest Rates."
Finance and Economics Discussion Series 2026-031. DOI 10.17016/FEDS.2026.031

Full protocol: `docs/Replication_Plan_FEDS_2026-031.docx`
Project context for Claude Code: `CLAUDE.md`

## Setup

```r
install.packages("renv")
renv::init()
renv::install(c("tidyverse", "lubridate", "sandwich", "lmtest",
                "broom", "strucchange", "fredr", "haven"))
renv::snapshot()
```

Put your FRED key in `~/.Renviron` as `FRED_API_KEY=...`. Never in the repo.

## Pipeline

| Stage | Scripts | Owner |
|---|---|---|
| Spine (frozen after week 1) | `00`-`03` | joint |
| Task A + Novelties 1, 2 | `10`-`12` | A |
| Tasks B, C, E + Novelties 3, 4 | `20`-`22` | B |
| Novelty 5 | `90` | joint |

`Rscript R/99_run_all.R` runs everything in order.

## Rules

1. One owner per file. Never edit a file you do not own.
2. Nothing downstream writes to `data/derived/`.
3. No data in git except the two whitelisted hand-collected CSVs.
4. Log every underdetermined choice in `docs/decisions_log.md`, one bullet per line,
   with initials.
5. Plain `.R` only. No `.Rmd` under version control.

## Status

- [ ] Decisions-log item 7 resolved (which r* object) - BLOCKS EVERYTHING
- [ ] Email sent to Diercks / Skaperdas
- [ ] Plante-Richter-Zubairy Dataverse deposit obtained
- [ ] Hazell & Hobler cross-section requested
- [ ] Table 3 reproduced (3.95 / 1.24 / 1.74)
- [ ] Table 1 reproduced (3.96 / 1.64 / 2.61 at 5f10)
- [ ] Table 2 attempted
- [ ] Table 1 intraday row: attempted or formally declared non-replicable
