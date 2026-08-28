source("R/05_make_shock_points.R")

table4 <- data.frame(
  年月 = format(shock_points$date, "%Y/%m"),
  実績CLI = shock_points$actual,
  予測CLI = shock_points$forecast,
  予測誤差 = shock_points$error,
  標準化誤差 = shock_points$z_error,
  方向 = shock_points$direction,
  check.names = FALSE
)

knitr::kable(
  table4,
  digits = 3,
  align = "c",
  caption = "通常の予測範囲から大きく外れた時点"
)
