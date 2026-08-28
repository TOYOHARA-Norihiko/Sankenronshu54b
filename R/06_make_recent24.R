source("R/04_rolling_ar2.R")

recent24 <- tail(
  roll_pred,
  24
)
