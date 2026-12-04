# 7. 小規模プロジェクト演習

**形式：グループ演習（約100分）＋発表（約20分）**

## ルール

- **CLIのみ** で解析フローを構築する（結果の確認にQGISを使うのは可）
- `run_all.sh` を1本実行すれば、`data/raw/` から最終成果物まで再生成できること
- 他グループが **あなたたちのリポジトリをクローンして実行できる** こと
- 生成AIの利用は可。ただし、AIが書いたコマンドもスクリプトに保存し、自分たちで実行・確認すること

## 準備：グループのリポジトリを決める

各グループで、**代表者1人の fork** を、グループ共通のリポジトリとして使います。

1. 代表者は、自分の fork のページで「**Settings**」→「**Collaborators**」→「**Add people**」から、グループのメンバーを招待する
2. メンバーは、GitHub から届く招待（メール、または GitHub の通知）を承認する
3. メンバーは、**代表者の fork のページ** から Codespace を作る（[環境構築](../setup.md) の手順3と同じ。ただし自分の fork ではなく、代表者の fork から作る）
4. 各自の Codespace で、標高データを取得しておく：`bash scripts/00_get_dem.sh`

代表者の fork から作った Codespace なら、メンバー全員が `git push` で同じリポジトリに記録を送れます。

```bash
git add scripts/ README.md
git commit -m "テーマAの処理フローを追加"
git push
```

!!! warning "同時に同じファイルを直さない"
    複数人が同じファイルを書き換えて push すると、後から push した人の操作がエラーになります（「先に `git pull` してください」という意味のメッセージが出ます）。
    - 担当するファイルを分ける（例：Aさんは `scripts/10_slope.sh`、Bさんは `scripts/20_stats.sh`）
    - push する前に `git pull` して、他の人の変更を取り込む

## テーマ（1つ選ぶ）

=== "A. 地形と市町村"

    **問い：** 岡山県の市町村のうち、急傾斜地（例：傾斜15度以上）の割合が高いのはどこか？

    - ヒント：`gdal raster slope` で傾斜を計算 → `gdal raster calc` で「15度以上なら1、未満なら0」のラスタを作る → `gdal raster zonal-stats --stat mean` で市町村ごとに平均する（＝急傾斜地の割合）
    - 注意：`calc` で NoData（データなし）を引き継ぐには、`--propagate-nodata` と `--nodata 255` が必要
    - 成果物：市町村別の急傾斜地割合の CSV、傾斜区分図（COG）

=== "B. 流域の土地利用と標高"

    **問い：** 流域の平均標高と、田の割合には、どんな関係があるか？

    - ヒント：`gdal raster zonal-stats --zones basin_6673.fgb` で流域ごとの平均標高 → `gdal vector sql` で流域ごとの田の割合（`lu_code = '0100'` の面積 ÷ 流域の全面積）→ 2つの CSV を `basin_id` で結合する（`join` コマンド）
    - 成果物：流域ごとの平均標高と田の割合の CSV

=== "C. 河川沿いの土地利用"

    **問い：** 河川から200m以内の土地利用は、県全体と比べてどう違うか？

    - ヒント：`gdal vector pipeline` で `read okayama_river.fgb ! reproject ! buffer --distance 200 ! write` → `gdal vector clip` で土地利用を切り抜く → `gdal vector sql` で土地利用ごとに面積を集計し、県全体と比べる
    - 成果物：河川沿いと県全体の土地利用構成の CSV

=== "D. 自由テーマ"

    自分の研究に近いテーマを設定してよい（講師に相談）。

## 進め方

```mermaid
flowchart LR
  A[問いを決める<br>10分] --> B[処理フローを<br>紙に描く<br>15分] --> C[1ステップずつ<br>コマンドで試す<br>45分] --> D[run_all.sh に<br>まとめる<br>20分] --> E[消して<br>再実行<br>10分]
```

1. **処理フローを先に紙に描く**（入力 → 処理 → 出力の箱と矢印）
2. 1ステップずつ、ターミナルで試して `gdal raster info` / `gdal vector info` で確認する
3. 動いたコマンドをスクリプトに移す
4. `data/work/` と `data/output/` を消して、`run_all.sh` で再生成できるか確かめる
5. `git commit` して `git push` する

## 提出物チェックリスト

- [ ] `README.md`：問い・使用データ・実行方法・結果の要約
- [ ] `scripts/run_all.sh`：これ1本で最後まで動く
- [ ] `data/raw/README.md`：元データの出典・版・取得日
- [ ] 成果物（CSV、図）
- [ ] Git の履歴が残っている

## 発表（1グループ3分）

- 問いと答え（1枚の図か表）
- 処理フロー図
- **一番つまずいた箇所と、どう解決したか**

## 相互検証

発表後、他グループのリポジトリを1つ選んで実行し、同じ結果が出るか確かめます。
