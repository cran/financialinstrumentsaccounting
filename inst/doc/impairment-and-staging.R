## ----setup, include=FALSE-----------------------------------------------------
knitr::opts_chunk$set(collapse=TRUE,comment="#>")
library(financialinstrumentsaccounting)

## -----------------------------------------------------------------------------
facts <- list(instrument_id="loan-1",impairment_scope="GENERAL_ECL",
              days_past_due=35,rating_orig=3,rating_current=5)
stage <- assess_stage(facts)
stage[c("stage","stage_reason")]

## -----------------------------------------------------------------------------
instrument <- list(instrument_id="loan-1",impairment_scope="GENERAL_ECL",
                   ecl_method="COMPONENT_PD_LGD_EAD",eir=.05,overlay=0)
pd <- list(list(scenario_id="base",year=1,marginal_pd=.02))
lgd <- list(list(scenario_id="base",year=1,lgd=.40))
ead <- list(list(scenario_id="base",year=1,ead=100000))
loss <- scenario_ecl(instrument,"STAGE_1",pd,lgd,ead,c(base=1))
stopifnot(abs(loss$summary$final_ecl-761.904761904762)<1e-8)
loss$details

## -----------------------------------------------------------------------------
poci_allowance_change(20,30)

