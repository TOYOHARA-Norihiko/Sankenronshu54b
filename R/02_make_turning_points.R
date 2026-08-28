source("R/01_simplified_bb.R")

peak_idx <- tp$index[
  tp$type == "Peak"
]

trough_idx <- tp$index[
  tp$type == "Trough"
]

peak_tbl <- data.frame(
  type = "Peak",
  index = peak_idx,
  ym = cli_rt$ym[peak_idx],
  date = cli_rt$date[peak_idx],
  cli = cli_rt$cli[peak_idx]
)

trough_tbl <- data.frame(
  type = "Trough",
  index = trough_idx,
  ym = cli_rt$ym[trough_idx],
  date = cli_rt$date[trough_idx],
  cli = cli_rt$cli[trough_idx]
)

turning_points <- rbind(
  peak_tbl,
  trough_tbl
)

turning_points <- turning_points[
  order(turning_points$date),
]

row.names(turning_points) <- NULL
