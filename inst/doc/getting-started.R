## ----setup, include=FALSE-----------------------------------------------------
knitr::opts_chunk$set(collapse=TRUE,comment="#>")

## -----------------------------------------------------------------------------
library(financialinstrumentsaccounting)
discount_factor(0.05,1)
effective_interest_rate(1000,list(c(1,1100)))
component_ecl(0.02,100000,0.40,0.05,1)

## -----------------------------------------------------------------------------
policy <- get_policy()
policy[c("policy_id","reporting_date","past_due_sicr_days")]
get_formula("F-ECL-001")

## -----------------------------------------------------------------------------
result <- run_dataset(load_reference_data("SMALL_SA_RETAIL_FIA"))
stopifnot(result$status == "APPROVED_REFERENCE")
get_metrics(result)[c("opening_gross_exposure","closing_allowance")]

