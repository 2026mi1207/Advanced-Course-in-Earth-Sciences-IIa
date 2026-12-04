# 環境構築

この講義では、全員が **同じ環境** で作業できることを優先し、**GitHub Codespaces** を使います。

## 最初に：ターミナルとシェル

この講義の作業は、すべて **ターミナル** で行います。ターミナルは、マウスではなく **文字で命令を打って** コンピュータを操作する画面です。打った命令を読んで実行するプログラムを **シェル** と呼び、この講義では **bash**（バッシュ）というシェルを使います。

ターミナルの使い方は、1日目の [2-1. はじめてのターミナル](day1/02-terminal.md) で一から説明します。ここでは「文字で命令を打つ画面がある」とだけ覚えておけば十分です。

## GitHub Codespaces とは

**GitHub Codespaces**（コードスペース）は、**インターネットの向こう側（クラウド）にある Linux のコンピュータを、ブラウザから使える** サービスです。

```mermaid
flowchart LR
  A["あなたのPC<br>（ブラウザだけ）"] -- インターネット --> B["GitHub のクラウド上の<br>Linux コンピュータ<br>（GDAL などが入っている）"]
```

- 自分のPCには、**何もインストールしなくてよい**（ブラウザだけあればよい）
- Windows でも Mac でも、全員が **まったく同じ環境** になる
- 講義に必要なソフト（GDAL、jq、Git）は、最初から入っている
- 画面は **VS Code**（プログラムを書くための定番エディタ）と同じ見た目で、下半分がターミナル

### 費用について

GitHub の個人アカウント（無料プラン）には、毎月 **120コア時間（2コアのマシンで60時間）** と **15GB のストレージ** の無料枠があります。2日間の講義で使うのは十数時間なので、**無料枠に収まります**。使った分は、起動した人自身のアカウントの無料枠から差し引かれます。

!!! tip "使い終わったら"
    ブラウザのタブを閉じれば、しばらく（初期設定では30分）操作がないと自動で停止し、無料枠の消費も止まります。
    講義が終わって不要になったら、[https://github.com/codespaces](https://github.com/codespaces) の一覧から削除しておきましょう。

## 起動の手順

事前に [GitHub](https://github.com/) のアカウントを作り、ログインしておいてください。

### 1. 講義のリポジトリを開く

[https://github.com/Toridai-GIS-Lab/Advanced-Course-in-Earth-Sciences-IIa](https://github.com/Toridai-GIS-Lab/Advanced-Course-in-Earth-Sciences-IIa) を開きます。
**リポジトリ** とは、ファイル一式とその変更履歴をまとめて保管する場所のことです。

### 2. Codespace を作る

緑の **「<> Code」** ボタンを押し、**「Codespaces」** タブを選び、**「Create codespace on main」** を押します。

![Code ボタンから Codespaces タブを開いたところ](assets/screenshots/codespaces_create.png){ loading=lazy }

（上の画像は、すでに Codespace を1つ作ってある場合の表示です。作成済みの Codespace が一覧に出ます。初めての場合は、ここに緑の「Create codespace on main」ボタンが表示されます。2つ目を作るときは「＋」を押します。）

### 3. 起動を待つ

新しいタブで、ブラウザ版の VS Code が開きます。初回は環境の準備に **数分** かかります。

途中で「**このフォルダー内のファイルの作成者を信頼しますか?**」と聞かれたら、**「フォルダーを信頼して続行」** を押します。講義のリポジトリは講師が作ったものなので、信頼して問題ありません。信頼しないとターミナルが使えません。

![フォルダーの信頼を確認する画面](assets/screenshots/codespace_trust.png){ loading=lazy }

### 4. ターミナルで確認する

画面下部のターミナルに `course $` と表示されたら準備完了です。次のように打って `Enter` を押します。

```bash
gdal --version
```

`GDAL 3.13.3, released ...` と表示されれば成功です。

![Codespace の画面](assets/screenshots/codespace_terminal.png){ loading=lazy }

| 画面の場所 | 名前 | 役割 |
|------------|------|------|
| 左 | エクスプローラー | ファイルとフォルダの一覧。クリックすると上のエディタで開く |
| 右上 | エディタ | ファイルの中身を見たり、書き換えたりする |
| 右下 | **ターミナル** | コマンドを打つ場所。この講義の作業の大半はここで行う |

ターミナルが見当たらないときは、`Ctrl + @`（Mac は `Ctrl + @` または `Cmd + J`）で開けます。

### 5. 標高データを取得する（最初の1回だけ）

```bash
bash scripts/00_get_dem.sh
```

詳しくは [配布データ](data.md) を参照してください。

### 2回目以降

[https://github.com/codespaces](https://github.com/codespaces) を開くと、作成済みの Codespace が一覧で表示されます。名前を押せば、前回の続きから再開できます。**毎回新しく作る必要はありません。**

![作成済みの Codespace の一覧](assets/screenshots/codespaces_list.png){ loading=lazy }

!!! note "環境そのものも、コードとして残っている"
    この Codespace の中身（GDAL のバージョン、追加のソフトなど）は、リポジトリの `.devcontainer/` フォルダにある設定ファイルで決まっています。
    **環境の作り方まで、人に渡せる形で残っている** ことも、この講義のテーマ（[過程が残る道具を使う](process.md)）の一部です。

## 講義の後に：自分のPCで使う

講義の後も自分の研究で使いたい人は、自分のPCに GDAL を入れます。conda-forge という配布元を使うのが確実です。

=== "Windows"

    1. [Miniforge](https://github.com/conda-forge/miniforge) をインストール
    2. [Git for Windows](https://gitforwindows.org/) をインストール（Git Bash という bash が付いてくる）
    3. Miniforge Prompt で以下を実行

    ```bash
    conda create -n cligis -c conda-forge "gdal>=3.13" jq
    conda activate cligis
    gdal --version
    ```

    !!! warning
        QGIS に付いてくる OSGeo4W Shell でも GDAL は動きますが、中身は Windows の `cmd` です。2日目の `for` ループやシェルスクリプトがそのまま動かないため、この講義では勧めません。
        WSL（Windows Subsystem for Linux）が使える人は、WSL 上で macOS / Linux の手順に従ってください。

=== "macOS / Linux"

    ```bash
    # Miniforge をインストールしたあと
    conda create -n cligis -c conda-forge "gdal>=3.13" jq
    conda activate cligis
    gdal --version
    ```

!!! warning "GDAL のバージョンについて"
    この講義で使う `gdal` コマンドは GDAL 3.11 で導入され、その後のバージョンで機能が次々に追加されています。資料のコマンドは **GDAL 3.13.3 で動作確認** しています。
    QGIS に同梱されている GDAL は古い場合があるので、必ず `gdal --version` で確認してください。
