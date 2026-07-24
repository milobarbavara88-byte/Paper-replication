# ==============================================================================
# 03_semi_panel.R  --  semiannual panel for the projection regression
# SPINE FILE. Jointly owned, frozen after week 1.
# Reads data/derived/daily_panel.rds + raw CBO/holdings/PTR
# Writes data/derived/semi_panel.rds
# ==============================================================================
source("R/00_setup.R")

# Alignment rules, stated explicitly in the paper:
#   - quarterly variables (Fed holdings, foreign holdings, PTR) are matched to
#     the QUARTER IN WHICH each CBO forecast is released
#   - the yield is the MONTHLY AVERAGE of the 5f10 in the MONTH of the release
#   - balance-sheet variables enter as SHARES OF GDP
#   - dependent variable in BASIS POINTS, debt regressor in PERCENTAGE POINTS
#
# Target: N = 84 over Feb 1985 - Jan 2025. That implies ~85 raw releases across
# 40 years, slightly more than two per year. You will probably land on a
# different count. That is fine and defensible AS LONG AS IT IS DOCUMENTED.
# Record your vintage list in docs/decisions_log.md item 6.

build_semi_panel <- function() {
  stop("TODO: implement")
  # assert_schema(df, SCHEMA_SEMI)
  # saveRDS(df, file.path(PATH_DERIVED, "semi_panel.rds"))
}

if (sys.nframe() == 0) build_semi_panel()
