source("R/05_make_shock_points.R")
source("R/00_make_cli_rt.R")

fan_data <- shock_points

fan_data$index <- match(
  fan_data$date,
  cli_rt$date
)

fan_data$cli_tm2 <- cli_rt$cli[
  fan_data$index - 2
]

fan_data$cli_tm1 <- cli_rt$cli[
  fan_data$index - 1
]

n_fan <- nrow(
  fan_data
)

par(
  mfrow = c(
    2,
    2
  )
)

for(i in seq_len(n_fan)){

  y_tm2 <- fan_data$cli_tm2[i]
  y_tm1 <- fan_data$cli_tm1[i]
  yhat <- fan_data$forecast[i]
  yact <- fan_data$actual[i]

  ylim_i <- range(
    c(
      y_tm2,
      y_tm1,
      yhat,
      yact,
      yhat - roll_pred$std_error[1],
      yhat + roll_pred$std_error[1]
    ),
    na.rm = TRUE
  )

  plot(
    c(
      -1,
      0,
      1
    ),
    c(
      y_tm2,
      y_tm1,
      yact
    ),
    type = "n",
    xaxt = "n",
    xlab = "",
    ylab = "CLI",
    ylim = ylim_i,
    main = format(
      fan_data$date[i],
      "%Y/%m"
    )
  )

  lines(
    c(
      -1,
      0,
      1
    ),
    c(
      y_tm2,
      y_tm1,
      yact
    ),
    lwd = 2
  )

  points(
    c(
      -1,
      0
    ),
    c(
      y_tm2,
      y_tm1
    ),
    pch = 16
  )

  polygon(
    c(
      0,
      1,
      1
    ),
    c(
      y_tm1,
      yhat - roll_pred$std_error[1],
      yhat + roll_pred$std_error[1]
    ),
    col = rgb(
      1,
      0,
      0,
      0.25
    ),
    border = "red"
  )

  segments(
    0,
    y_tm1,
    1,
    yhat,
    lty = 2,
    lwd = 2,
    col = "red"
  )

  points(
    1,
    yhat,
    pch = 1,
    cex = 1.2,
    col = "red"
  )

  points(
    1,
    yact,
    pch = 19,
    cex = 1.2
  )

  axis(
    1,
    at = c(
      -1,
      0,
      1
    ),
    labels = c(
      "t-2",
      "t-1",
      "t"
    )
  )
}

par(
  mfrow = c(
    1,
    1
  )
)
