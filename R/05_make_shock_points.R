source("R/04_rolling_ar2.R")

roll_pred$z_error <- roll_pred$error /
  roll_pred$std_error

shock_points <- roll_pred[
  roll_pred$shock_flag == 1,
]

shock_points$direction <- ifelse(
  shock_points$error < 0,
  "下方",
  "上方"
)
