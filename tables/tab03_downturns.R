source("R/03_make_downturns.R")

downturns$duration_months <- as.integer(
  12 * (
    as.integer(format(downturns$trough_date, "%Y")) -
    as.integer(format(downturns$peak_date, "%Y"))
  ) +
  (
    as.integer(format(downturns$trough_date, "%m")) -
    as.integer(format(downturns$peak_date, "%m"))
  )
)

downturns$change <- downturns$trough_cli -
  downturns$peak_cli

table3 <- data.frame(
  ピーク = format(downturns$peak_date, "%Y/%m"),
  トラフ = format(downturns$trough_date, "%Y/%m"),
  `期間(月)` = downturns$duration_months,
  `ピークのCLI` = downturns$peak_cli,
  `トラフのCLI` = downturns$trough_cli,
  変化幅 = downturns$change,
  check.names = FALSE
)

knitr::kable(
  table3,
  digits = 3,
  align = "c",
  caption = "CLIの下降局面の数値的特徴"
)
