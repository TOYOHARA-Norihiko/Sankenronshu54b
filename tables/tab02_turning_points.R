source("R/02_make_turning_points.R")

table2 <- turning_points[
  ,
  c(
    "type",
    "date",
    "cli"
  )
]

table2$type <- ifelse(
  table2$type == "Peak",
  "ピーク",
  "トラフ"
)

table2$date <- format(
  table2$date,
  "%Y/%m"
)

names(table2) <- c(
  "種類",
  "年月",
  "CLI"
)

knitr::kable(
  table2,
  digits = 3,
  align = "c",
  caption = "BB法によるCLIのピークとトラフ"
)
