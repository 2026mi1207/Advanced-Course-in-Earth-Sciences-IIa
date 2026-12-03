#!/usr/bin/env bash
# これ1本で、data/raw から最終成果物まで再生成する
set -euo pipefail
cd "$(dirname "$0")/.."

# 標高データが未取得なら取得する（初回のみ。ネットワークが必要）
if ! ls data/raw/dem/*.tif >/dev/null 2>&1; then
  bash scripts/00_get_dem.sh
fi

rm -rf data/work data/output
bash scripts/01_prepare.sh
bash scripts/02_stats.sh
