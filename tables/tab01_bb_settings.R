source("R/01_simplified_bb.R")

bb_settings <- data.frame(
  parameter = c(
    "Peak Area",
    "Minimum Phase",
    "Minimum Cycle"
  ),
  setting = c(
    peak_area,
    min_phase,
    min_cycle
  ),
  meaning = c(
    "前後5か月でピーク・トラフ候補を探索",
    "ピークとトラフを最低9か月",
    "ピーク間・トラフ間を最低24か月"
  )
)

knitr::kable(
  bb_settings,
  align = "c",
  caption = "BB法の設定"
)
