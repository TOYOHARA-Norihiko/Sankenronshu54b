source("R/03_make_downturns.R")

ylim0 <- range(
  cli_rt$cli,
  na.rm = TRUE
)

plot(
  cli_rt$date,
  cli_rt$cli,
  type = "n",
  xlab = "Date",
  ylab = "CLI",
  main = "CLI with Simplified Bry-Boschan Turning Points",
  ylim = ylim0
)

if(nrow(downturns) > 0){

  for(i in 1:nrow(downturns)){

    rect(
      xleft = downturns$peak_date[i],
      ybottom = ylim0[1],
      xright = downturns$trough_date[i],
      ytop = ylim0[2],
      density = 20,
      angle = 45,
      col = "gray80",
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
  cli_rt$date[peak_idx],
  cli_rt$cli[peak_idx],
  pch = 24,
  bg = "white",
  cex = 1.2
)

points(
  cli_rt$date[trough_idx],
  cli_rt$cli[trough_idx],
  pch = 25,
  bg = "white",
  cex = 1.2
)

legend(
  "topleft",
  legend = c(
    "CLI",
    "Peak",
    "Trough",
    "Downturn"
  ),
  lwd = c(
    2,
    NA,
    NA,
    NA
  ),
  pch = c(
    NA,
    24,
    25,
    15
  ),
  pt.bg = c(
    NA,
    "white",
    "white",
    "gray80"
  ),
  bty = "n"
)
