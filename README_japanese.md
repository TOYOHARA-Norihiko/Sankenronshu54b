# 兵庫CLI：論文図表再現用Rスクリプト

このフォルダは、論文「兵庫CLIのローリング予測と景気転換点」の図表を再現するために、
`no107f.rmd` の処理をできるだけ細かいRスクリプトに分割したものです。

## データ

`data/兵庫cliデータ.xlsx` を配置してください。

Excelファイルの `兵庫CLI` シートは、
横方向が公表時点、縦方向が対象時点であることを前提とします。

## 基礎処理

- `R/00_make_cli_rt.R`
  - Excelデータの読み込み
  - 公表時点と対象時点が一致する対角要素の抽出
  - `date` を加えたリアルタイムCLIデータフレーム `cli_rt` の作成

- `R/01_simplified_bb.R`
  - Peak Area = 5
  - Minimum Phase = 9
  - Minimum Cycle = 24
  - Simplified Bry-Boschan法によるピークとトラフの抽出

- `R/02_make_turning_points.R`
  - ピークとトラフの一覧 `turning_points` の作成

- `R/03_make_downturns.R`
  - ピークから次のトラフまでを下降局面として `downturns` を作成

- `R/04_rolling_ar2.R`
  - 12か月固定窓によるAR(2)ローリング1期先予測
  - 予測誤差と急変判定の基礎変数を作成

- `R/05_make_shock_points.R`
  - |z| > 2 の急変点 `shock_points` を作成

- `R/06_make_recent24.R`
  - 直近24か月の予測結果 `recent24` を作成

## 論文の表

- `tables/tab01_bb_settings.R`：表1 BB法の設定
- `tables/tab02_turning_points.R`：表2 BB法によるCLIのピークとトラフ
- `tables/tab03_downturns.R`：表3 CLIの下降局面の数値的特徴
- `tables/tab04_shock_points.R`：表4 通常の予測範囲から大きく外れた時点
- `tables/tab05_shock_context.R`：表5 急変点の局面上の位置づけ
- `tables/tab06_recent24.R`：表6 直近24か月のAR(2)ローリング1期先予測

## 論文の図

- `figures/fig01_cli_turning_points.R`：図1 兵庫県CLIのピークとトラフと下降局面
- `figures/fig02_cli_downturn_shocks.R`：図2 兵庫CLIの下降局面とローリング予測による急変点
- `figures/fig03_standardized_shock_errors.R`：図3 標準化ローリング予測誤差
- `figures/fig04_forecast_fan.R`：図4 急変点における直前の実績経路と1期先予測扇
- `figures/fig05_recent24_forecast.R`：図5 直近24か月の実績CLIと1期先予測
- `figures/fig06_actual_vs_forecast.R`：図6 直近24か月における予測値と実績値の対応

各スクリプトは、GitHubリポジトリのルートを作業ディレクトリとして実行することを前提としています。
