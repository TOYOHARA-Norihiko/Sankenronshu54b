source("R/00_make_cli_rt.R")

window_size <- 12
shock_sd <- 2

roll_pred <- data.frame()

for(t in (window_size + 3):nrow(cli_rt)){

  train_end <- t - 1
  train_start <- train_end - window_size + 1

  idx_y <- train_start:train_end

  y <- cli_rt$cli[idx_y]
  x1 <- cli_rt$cli[idx_y - 1]
  x2 <- cli_rt$cli[idx_y - 2]

  dat_roll <- data.frame(
    y = y,
    x1 = x1,
    x2 = x2
  )

  if(all(complete.cases(dat_roll))){

    m <- lm(
      y ~ x1 + x2,
      data = dat_roll
    )

    pred_t <- coef(m)[1] +
      coef(m)[2] * cli_rt$cli[t - 1] +
      coef(m)[3] * cli_rt$cli[t - 2]

    err_t <- cli_rt$cli[t] - pred_t

    tmp <- data.frame(
      date = cli_rt$date[t],
      ym = cli_rt$ym[t],
      actual = cli_rt$cli[t],
      forecast = pred_t,
      error = err_t,
      abs_error = abs(err_t),
      a = coef(m)[1],
      b = coef(m)[2],
      c = coef(m)[3],
      r2 = summary(m)$r.squared
    )

    roll_pred <- rbind(
      roll_pred,
      tmp
    )
  }
}

roll_pred$std_error <- sd(
  roll_pred$error,
  na.rm = TRUE
)

roll_pred$shock_flag <- ifelse(
  roll_pred$abs_error >
    shock_sd * roll_pred$std_error,
  1,
  0
)
