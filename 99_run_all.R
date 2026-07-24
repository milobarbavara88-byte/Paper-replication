# ==============================================================================
# 22_taskE_daily.R  --  Table 2, daily probability regression
# OWNER: B
#
# INTUITION. The event study rests on one observation. This spreads
# identification across the month before the runoff: as the betting-market
# probability drifted, expected deficits drifted with it, and yields should have
# tracked. If the slope matches the single-day jump, the two corroborate.
# ==============================================================================
source("R/00_setup.R")
daily <- readRDS(file.path(PATH_DERIVED, "daily_panel.rds"))
prob  <- read_csv(file.path(PATH_RAW, "predictit_daily.csv"), show_col_types = FALSE)

SAMPLE_START <- as.Date("2020-12-14")
SAMPLE_END   <- as.Date("2021-01-08")

df <- daily |>
  inner_join(prob, by = "date") |>
  filter(date >= SAMPLE_START, date <= SAMPLE_END) |>
  mutate(x = PROB_TO_DEBT_PP * prob)   # footnote 7: x is in pp of debt/GDP

# DECISION 4a: LEVELS OR DIFFERENCES.
# The introduction describes regressing daily CHANGES on the probability, but
# equation (1) is written in levels, and N = 18 is exactly the number of
# business days in the window -- differencing would leave 17. So the table is
# almost certainly levels-on-levels despite the prose. Run BOTH, report levels
# as baseline, and flag the discrepancy. This is a finding, not a nuisance.
m_lev <- lm(tips_5f10 ~ x, data = df)
# m_dif <- lm(diff(tips_5f10) ~ diff(x), ...)

message("N = ", nobs(m_lev), " (paper reports 18 -> evidence for levels)")

# DECISION 4b: Newey-West lag unstated, and at N=18 results are sensitive.
for (L in c(1, 2)) print(nw_tidy(m_lev, lag = L))

# SCREENING NOTE. This is the weakest cell in the paper. The 10y TIPS
# coefficient is 0.63 with SE 1.00 -- insignificant, and an order of magnitude
# from the event-study 2.58. Footnote 8 blames the inflation and liquidity
# components. That is assertable but untested in the paper; testing it is nearly
# free once 12_novelty2 gives you the full component set.
