#!/usr/bin/env bash

# 元のデータがなければ以下実行
# 金井が追加
bash scripts/00_get_dem.sh 
bash scripts/01_prepare.sh 

mkdir data/output

#藤井が追加
bash scripts/02_stats.sh  #傾斜を0と1に分類
