library(openxlsx)
library(knitr)

filnam <- file.path("data", "兵庫cliデータ.xlsx")

cli_raw <- read.xlsx(
  filnam,
  sheet = "兵庫CLI",
  colNames = FALSE
)

ym_to_date <- function(ym){

  as.Date(
    paste0(
      ym %/% 100,
      "-",
      sprintf("%02d", ym %% 100),
      "-01"
    )
  )
}

pub_ym <- as.numeric(
  unlist(cli_raw[1, -1])
)

target_ym <- as.numeric(
  unlist(cli_raw[-1, 1])
)

cli_mat <- as.matrix(
  cli_raw[-1, -1]
)

storage.mode(cli_mat) <- "numeric"

cli_rt <- data.frame()

for(j in seq_along(pub_ym)){

  ym_t <- pub_ym[j]

  i_t <- match(
    ym_t,
    target_ym
  )

  if(!is.na(i_t)){

    tmp <- data.frame(
      ym = ym_t,
      cli = cli_mat[i_t, j]
    )

    cli_rt <- rbind(
      cli_rt,
      tmp
    )
  }
}

cli_rt$date <- ym_to_date(
  cli_rt$ym
)

cli_rt <- cli_rt[
  order(cli_rt$date),
]
