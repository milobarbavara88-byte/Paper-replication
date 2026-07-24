# ==============================================================================
# 20_taskB_event.R  --  Table 1, one-day event study
# OWNER: B
#
# INTUITION. The runoff isolated almost exactly one question: will there be
# another large debt-financed transfer programme? The presidency and House were
# settled in November and already priced; the filibuster meant a bare Senate
# majority could pass little beyond budget reconciliation. Markets had it at a
# coin flip the night before. So the overnight move is attributable to the
# fiscal channel.
#
# THIS IS NOT A REGRESSION. Six subtractions, each divided by SHOCK_PP.
# ==============================================================================
source("R/00_setup.R")
daily <- readRDS(file.path(PATH_DERIVED, "daily_panel.rds"))

series <- c("tips_10y", "rstar_10y", "rtp_10y",
            "tips_5f10", "rstar_5f10", "rtp_5f10")

pre  <- daily[daily$date == EVENT_DATE_PRE,  series]
post <- daily[daily$date == EVENT_DATE_POST, series]

delta_bp   <- unlist(post - pre)                  # ensure units are bp, not pp
elasticity <- scale_to_elasticity(delta_bp)       # baseline SHOCK_PP = 2.0
sensitivity <- scale_to_elasticity(delta_bp, SHOCK_PP_SENSITIVITY)

# --- checks before believing anything ----------------------------------------
# 1. The paper says the 10y NOMINAL yield rose ~10bp on the day. Table 1 reports
#    2.58 for the 10y real TIPS yield, implying a raw real move near 5.3bp -- so
#    roughly half the nominal move was inflation compensation. If your raw
#    numbers do not land there, STOP and fix the data.
# 2. Components fail to sum, correctly: 1.64 + 2.61 = 4.25 vs TIPS 3.96.
#    The gap is the TIPS liquidity premium.
# 3. The one-day 10y TIPS estimate (2.58, p = 0.11) is NOT significant. The
#    abstract reports only the components that are. Worth a sentence.
