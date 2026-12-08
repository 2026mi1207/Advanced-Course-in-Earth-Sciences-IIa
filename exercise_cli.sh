!/usr/bin/env bash
# 倉敷市の標高と土地利用を切り出す
set -euo pipefail

# 1. 倉敷市だけを取り出す（属性で抽出）
    gdal vector filter --where "city_name = '倉敷市'"   data/work/city_6673.fgb data/work/kurashiki.fgb
    # 2. 土地利用を、倉敷市の形で切り抜く
    gdal vector clip --like data/work/kurashiki.fgb   data/work/landuse_6673.fgb data/work/landuse_kurashiki.fgb
    # 3. 標高を、倉敷市の形で切り抜く
    gdal raster clip --like data/work/kurashiki.fgb   data/work/dem_N34E133_6673.tif data/work/dem_kurashiki.tif
# cog作成
 gdal raster convert --of COG data/work/dem_kurashiki.tif data/work/dem_kurashiki_cog.tif

