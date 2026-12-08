#!/usr/bin/env bash

# 元のデータがなければ以下実行
# 金井が追加
bash scripts/00_get_dem.sh 
bash scripts/01_prepare.sh 

mkdir data/output

#藤井が追加
gdal raster slope data/work/dem_6673.tif data/work/slope.tif  #DEMデータから傾斜を計算
gdal raster reclassify -m "[0,15)=0; [15,90]=1; NO_DATA=NO_DATA" \
  data/work/slope.tif data/work/steep.tif  #傾斜を15°を境に0と1に分類

#岡信が追加
#市町村ごとの平均を出す
gdal raster zonal-stats --zones data/work/city_6673.fgb --include-field city_name \
  --stat mean data/work/steep.tif data/output/steep_ratio.csv　　
#2列目(平均値)を昇順に並べて上から3つを表示
sort -t, -k2 -n -r data/output/steep_ratio.csv | head -3