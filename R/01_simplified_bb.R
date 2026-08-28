source("R/00_make_cli_rt.R")

peak_area <- 5
min_phase <- 9
min_cycle <- 24

simplified_bb <- function(
  x,
  peak_area = 5,
  min_phase = 9,
  min_cycle = 24
){

  n <- length(x)

  peak_idx <- integer(0)
  trough_idx <- integer(0)

  for(i in (peak_area + 1):(n - peak_area)){

    w <- x[
      (i - peak_area):(i + peak_area)
    ]

    if(
      x[i] == max(
        w,
        na.rm = TRUE
      )
    ){
      peak_idx <- c(
        peak_idx,
        i
      )
    }

    if(
      x[i] == min(
        w,
        na.rm = TRUE
      )
    ){
      trough_idx <- c(
        trough_idx,
        i
      )
    }
  }

  tp <- rbind(
    data.frame(
      index = peak_idx,
      type = "Peak",
      value = x[peak_idx]
    ),
    data.frame(
      index = trough_idx,
      type = "Trough",
      value = x[trough_idx]
    )
  )

  tp <- tp[
    order(tp$index),
  ]

  repeat{

    if(nrow(tp) <= 1){
      break
    }

    changed <- FALSE
    i <- 2

    while(i <= nrow(tp)){

      if(
        tp$type[i] ==
        tp$type[i - 1]
      ){

        if(
          tp$type[i] ==
          "Peak"
        ){

          if(
            tp$value[i] >
            tp$value[i - 1]
          ){
            tp <- tp[-(i - 1), ]
          } else {
            tp <- tp[-i, ]
          }

        } else {

          if(
            tp$value[i] <
            tp$value[i - 1]
          ){
            tp <- tp[-(i - 1), ]
          } else {
            tp <- tp[-i, ]
          }
        }

        changed <- TRUE
        break
      }

      i <- i + 1
    }

    if(!changed){
      break
    }
  }

  repeat{

    if(nrow(tp) <= 1){
      break
    }

    d <- diff(
      tp$index
    )

    bad <- which(
      d < min_phase
    )

    if(length(bad) == 0){
      break
    }

    i <- bad[1]

    i1 <- tp$index[i]
    i2 <- tp$index[i + 1]

    lo1 <- max(
      1,
      i1 - peak_area
    )

    hi1 <- min(
      n,
      i1 + peak_area
    )

    lo2 <- max(
      1,
      i2 - peak_area
    )

    hi2 <- min(
      n,
      i2 + peak_area
    )

    if(
      tp$type[i] ==
      "Peak"
    ){

      prom1 <- tp$value[i] -
        min(
          x[lo1:hi1],
          na.rm = TRUE
        )

    } else {

      prom1 <- max(
        x[lo1:hi1],
        na.rm = TRUE
      ) -
        tp$value[i]
    }

    if(
      tp$type[i + 1] ==
      "Peak"
    ){

      prom2 <- tp$value[i + 1] -
        min(
          x[lo2:hi2],
          na.rm = TRUE
        )

    } else {

      prom2 <- max(
        x[lo2:hi2],
        na.rm = TRUE
      ) -
        tp$value[i + 1]
    }

    if(
      prom1 < prom2
    ){
      tp <- tp[-i, ]
    } else {
      tp <- tp[-(i + 1), ]
    }

    repeat{

      if(nrow(tp) <= 1){
        break
      }

      same <- which(
        tp$type[-1] ==
        tp$type[-nrow(tp)]
      )

      if(length(same) == 0){
        break
      }

      j <- same[1] + 1

      if(
        tp$type[j] ==
        "Peak"
      ){

        if(
          tp$value[j] >
          tp$value[j - 1]
        ){
          tp <- tp[-(j - 1), ]
        } else {
          tp <- tp[-j, ]
        }

      } else {

        if(
          tp$value[j] <
          tp$value[j - 1]
        ){
          tp <- tp[-(j - 1), ]
        } else {
          tp <- tp[-j, ]
        }
      }
    }
  }

  repeat{

    peak_rows <- which(
      tp$type == "Peak"
    )

    trough_rows <- which(
      tp$type == "Trough"
    )

    changed <- FALSE

    if(length(peak_rows) >= 2){

      dp <- diff(
        tp$index[peak_rows]
      )

      badp <- which(
        dp < min_cycle
      )

      if(length(badp) > 0){

        j1 <- peak_rows[badp[1]]
        j2 <- peak_rows[badp[1] + 1]

        if(
          tp$value[j1] >=
          tp$value[j2]
        ){
          tp <- tp[-j2, ]
        } else {
          tp <- tp[-j1, ]
        }

        changed <- TRUE
      }
    }

    if(!changed & length(trough_rows) >= 2){

      dt <- diff(
        tp$index[trough_rows]
      )

      badt <- which(
        dt < min_cycle
      )

      if(length(badt) > 0){

        j1 <- trough_rows[badt[1]]
        j2 <- trough_rows[badt[1] + 1]

        if(
          tp$value[j1] <=
          tp$value[j2]
        ){
          tp <- tp[-j2, ]
        } else {
          tp <- tp[-j1, ]
        }

        changed <- TRUE
      }
    }

    if(!changed){
      break
    }
  }

  tp <- tp[
    order(tp$index),
  ]

  row.names(tp) <- NULL

  tp
}

tp <- simplified_bb(
  cli_rt$cli,
  peak_area = peak_area,
  min_phase = min_phase,
  min_cycle = min_cycle
)

tp
