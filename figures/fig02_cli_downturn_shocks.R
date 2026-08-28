source("R/03_make_downturns.R")
source("R/05_make_shock_points.R")

ylim_main <- range(
  cli_rt$cli,
  na.rm = TRUE
)

plot(
  cli_rt$date,
  cli_rt$cli,
  type = "n",
  xlab = "Date",
  ylab = "CLI",
  main = "CLI, downturns and forecast misses",
  ylim = ylim_main
)

if(nrow(downturns) > 0){

  for(i in 1:nrow(downturns)){

    rect(
      xleft = downturns$peak_date[i],
      ybottom = ylim_main[1],
      xright = downturns$trough_date[i],
      ytop = ylim_main[2],
      density = 20,
      angle = 45,
      col = "gray85",
      border = NA
    )
  }
}

lines(
  cli_rt$date,
  cli_rt$cli,
  lwd = 2
)

points(
  shock_points$date,
  shock_points$actual,
  pch = 19,
  cex = 1.3,
  col = "red"
)

text(
  shock_points$date,
  shock_points$actual,
  labels = format(
    shock_points$date,
    "%Y/%m"
  ),
  pos = 3,
  cex = 0.75,
  col = "red"
)

legend(
  "topleft",
  legend = c(
    "Actual CLI",
    "Downturn",
    "Forecast miss"
  ),
  lwd = c(
    2,
    NA,
    NA
  ),
  pch = c(
    NA,
    15,
    19
  ),
  pt.bg = c(
    NA,
    "gray85",
    NA
  ),
  col = c(
    "black",
    "gray85",
    "red"
  ),
  bty = "n"
)
