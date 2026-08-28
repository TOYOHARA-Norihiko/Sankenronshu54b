source("R/06_make_recent24.R")

ylim_recent <- range(
  c(
    recent24$actual,
    recent24$forecast
  ),
  na.rm = TRUE
)

plot(
  recent24$date,
  recent24$actual,
  type = "o",
  pch = 16,
  lwd = 2,
  xlab = "Date",
  ylab = "CLI",
  main = "Actual and forecast CLI: recent 24 months",
  ylim = ylim_recent
)

lines(
  recent24$date,
  recent24$forecast,
  type = "o",
  pch = 16,
  lwd = 2,
  lty = 2
)

legend(
  "topleft",
  legend = c(
    "Actual CLI",
    "Forecast"
  ),
  lwd = c(
    2,
    2
  ),
  lty = c(
    1,
    2
  ),
  pch = c(
    16,
    16
  ),
  bty = "n"
)
