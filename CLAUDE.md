# ==============================================================================
# 02_build_curves.R  --  assemble the daily panel, construct 5f10
# SPINE FILE. Jointly owned, frozen after week 1.
# Reads data/raw/, writes data/derived/daily_panel.rds
# ==============================================================================
source("R/00_setup.R")

build_curves <- function(model = TS_MODEL) {
  stopifnot(model %in% TS_MODELS_AVAILABLE)

  # nominal + TIPS ------------------------------------------------------------
  # TODO: read the two GSW files, keep 5/10/15y, join on date.

  # decomposition -------------------------------------------------------------
  decomp <- switch(model,
    dkw = stop("TODO: read data/raw/dkw.csv"),
    acm = stop("TODO: NOVELTY 5 -- Adrian-Crump-Moench. Nominal-only decomposition;
                you will be decomposing the nominal rather than the real 5f10.
                DISCLOSE THIS, do not paper over it."),
    kw  = stop("TODO: Kim-Wright, posted by the Board.")
  )

  # forward construction ------------------------------------------------------
  # Apply forward_5f10() identically to nominal, TIPS, and EVERY component.
  # If you apply it to some series and not others the identities will break.

  # df <- ... assemble ...
  # assert_schema(df, SCHEMA_DAILY)
  # check_decomposition(df, "5f10")
  # saveRDS(df, file.path(PATH_DERIVED, "daily_panel.rds"))
  stop("TODO: implement")
}

if (sys.nframe() == 0) build_curves()
