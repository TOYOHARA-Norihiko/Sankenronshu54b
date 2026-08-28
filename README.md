# Hyogo CLI: R Scripts for Reproducing Paper Figures and Tables

This folder contains R scripts that break down the processing of `no107f.rmd` into finer, modular scripts to reproduce the figures and tables for the paper "Rolling Forecasts and Business Cycle Turning Points of the Hyogo CLI".

## Data

Place `data/兵庫cliデータ.xlsx` here.

It is assumed that in the `兵庫CLI` sheet of the Excel file, the horizontal axis represents the publication date and the vertical axis represents the reference date.

## Basic Processing

- `R/00_make_cli_rt.R`
  - Read Excel data
  - Extract diagonal elements where the publication date matches the reference date
  - Create the real-time CLI data frame `cli_rt` with an added `date` column

- `R/01_simplified_bb.R`
  - Peak Area = 5
  - Minimum Phase = 9
  - Minimum Cycle = 24
  - Extract peaks and troughs using the Simplified Bry-Boschan method

- `R/02_make_turning_points.R`
  - Create a list of peaks and troughs `turning_points`

- `R/03_make_downturns.R`
  - Create `downturns` by defining the period from a peak to the next trough as a downturn phase

- `R/04_rolling_ar2.R`
  - Perform 1-step ahead AR(2) rolling forecasts using a 12-month fixed window
  - Create basic variables for forecast errors and shock (sudden change) detection

- `R/05_make_shock_points.R`
  - Create `shock_points` for sudden changes where |z| > 2

- `R/06_make_recent24.R`
  - Create the forecast results for the most recent 24 months `recent24`

## Paper Tables

- `tables/tab01_bb_settings.R` : Table 1: Settings for the BB Method
- `tables/tab02_turning_points.R` : Table 2: CLI Peaks and Troughs using the BB Method
- `tables/tab03_downturns.R` : Table 3: Numerical Characteristics of CLI Downturn Phases
- `tables/tab04_shock_points.R` : Table 4: Points Deviating Significantly from the Normal Forecast Range
- `tables/tab05_shock_context.R` : Table 5: Contextual Positioning of Shock Points within Business Cycle Phases
- `tables/tab06_recent24.R` : Table 6: AR(2) Rolling 1-Step Ahead Forecasts for the Recent 24 Months

## Paper Figures

- `figures/fig01_cli_turning_points.R` : Figure 1: Peaks, Troughs, and Downturn Phases of the Hyogo CLI
- `figures/fig02_cli_downturn_shocks.R` : Figure 2: Hyogo CLI Downturn Phases and Shock Points from Rolling Forecasts
- `figures/fig03_standardized_shock_errors.R` : Figure 3: Standardized Rolling Forecast Errors
- `figures/fig04_forecast_fan.R` : Figure 4: Actual Trajectory Just Before Shock Points and 1-Step Ahead Forecast Fan
- `figures/fig05_recent24_forecast.R` : Figure 5: Actual CLI and 1-Step Ahead Forecasts for the Recent 24 Months
- `figures/fig06_actual_vs_forecast.R` : Figure 6: Comparison of Actual vs. Forecast Values for the Recent 24 Months

Each script assumes that the root of the GitHub repository is set as the working directory.