source("R/06_make_recent24.R")

table6 <- recent24[
  ,
  c(
    "date",
    "actual",
    "forecast",
    "error",
    "r2"
  )
]

table6$date <- format(
  table6$date,
  "%Y/%m"
)

names(table6) <- c(
  "年月",
  "実績CLI",
  "予測CLI",
  "予測誤差",
  "R2"
)

knitr::kable(
  table6,
  digits = 3,
  align = "c",
  caption = "直近24か月のAR(2)ローリング1期先予測"
)
