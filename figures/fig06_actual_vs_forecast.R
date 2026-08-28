source("R/06_make_recent24.R")

xy_lim <- range(
  c(
    recent24$forecast,
    recent24$actual
  ),
  na.rm = TRUE
)

plot(
  recent24$forecast,
  recent24$actual,
  pch = 16,
  xlab = "Forecast CLI",
  ylab = "Actual CLI",
  main = "Actual vs forecast: recent 24 months",
  xlim = xy_lim,
  ylim = xy_lim
)

abline(
  a = 0,
  b = 1,
  lty = 2
)
