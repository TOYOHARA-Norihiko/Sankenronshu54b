source("R/05_make_shock_points.R")

plot(
  seq_len(nrow(shock_points)),
  shock_points$z_error,
  type = "h",
  lwd = 12,
  xaxt = "n",
  xlab = "",
  ylab = "標準化予測誤差 z",
  main = "急変点の標準化予測誤差",
  ylim = range(
    c(
      shock_points$z_error,
      -2,
      2
    ),
    na.rm = TRUE
  )
)

axis(
  1,
  at = seq_len(nrow(shock_points)),
  labels = format(
    shock_points$date,
    "%Y/%m"
  )
)

abline(
  h = 0,
  lty = 1
)

abline(
  h = c(
    -2,
    2
  ),
  lty = 2
)

text(
  seq_len(nrow(shock_points)),
  shock_points$z_error,
  labels = sprintf(
    "%+.3f",
    shock_points$z_error
  ),
  pos = ifelse(
    shock_points$z_error > 0,
    3,
    1
  ),
  cex = 0.8
)
