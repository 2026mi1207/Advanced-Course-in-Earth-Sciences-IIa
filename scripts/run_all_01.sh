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


