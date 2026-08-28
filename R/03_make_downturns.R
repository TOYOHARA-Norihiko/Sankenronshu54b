source("R/02_make_turning_points.R")

downturns <- data.frame()

for(i in seq_along(peak_idx)){

  tr_after <- trough_idx[
    trough_idx > peak_idx[i]
  ]

  if(length(tr_after) > 0){

    t_idx <- tr_after[1]

    tmp <- data.frame(
      peak_ym = cli_rt$ym[peak_idx[i]],
      peak_date = cli_rt$date[peak_idx[i]],
      trough_ym = cli_rt$ym[t_idx],
      trough_date = cli_rt$date[t_idx],
      peak_cli = cli_rt$cli[peak_idx[i]],
      trough_cli = cli_rt$cli[t_idx]
    )

    downturns <- rbind(
      downturns,
      tmp
    )
  }
}
