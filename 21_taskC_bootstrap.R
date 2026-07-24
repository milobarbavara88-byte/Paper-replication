# ==============================================================================
# 01_download.R  --  fetch everything obtainable programmatically
# SPINE FILE. Jointly owned, frozen after week 1.
# Writes to data/raw/. Never writes to data/derived/.
# ==============================================================================
source("R/00_setup.R")

# ---- 1. Gurkaynak-Sack-Wright nominal zero-coupon curve (feds200628) ----------
# Fed Board publishes the fitted Svensson curve daily back to 1961.
# TODO: point at the current CSV URL; the file is large, cache locally.
download_gsw_nominal <- function(dest = file.path(PATH_RAW, "gsw_nominal.csv")) {
  stop("TODO: implement. Need columns SVENY05, SVENY10, SVENY15.")
}

# ---- 2. GSW TIPS curve (feds200805) ------------------------------------------
download_gsw_tips <- function(dest = file.path(PATH_RAW, "gsw_tips.csv")) {
  stop("TODO: implement. Need TIPSY05, TIPSY10, TIPSY15.")
}

# ---- 3. DKW decomposition output ---------------------------------------------
# Daily. Published by the Fed Board alongside the "Tips from TIPS: Update and
# Discussions" FEDS Note. Output only -- model parameters are NOT public, which
# is what blocks the intraday row of Table 1.
download_dkw <- function(dest = file.path(PATH_RAW, "dkw.csv")) {
  stop("TODO: implement.")
}

# ---- 4. FRED series ----------------------------------------------------------
# Foreign official Treasury holdings (Z.1), nominal GDP.
# Use fredr; put the API key in ~/.Renviron as FRED_API_KEY, never in the repo.
download_fred <- function() {
  stop("TODO: implement.")
}

# ---- 5. NOT AUTOMATABLE ------------------------------------------------------
# These arrive by hand and live in data/raw/ as committed CSVs:
#   cbo_vintages_manual.csv  -- 5-year-ahead publicly-held debt projections,
#                               one row per CBO release, Feb 1985 - present.
#                               Fastest route: the Plante-Richter-Zubairy ReStat
#                               Dataverse deposit. Slow route: CBO archive.
#   ib_forecasts.csv         -- Hazell & Hobler investment-bank deficit forecast
#                               cross-section. WALLED. See docs/decisions_log.md.
#   predictit_daily.csv      -- Georgia runoff daily closes. UNRELIABLE source.
#   fed_holdings.csv         -- H.4.1 + Fries (2018) for pre-2018Q2.
#   ptr.csv                  -- FRB/US database.
