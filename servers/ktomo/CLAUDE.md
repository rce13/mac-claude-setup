# ktomo-ws 共通ルール

## マシン
ktomo-ws: Xeon6 48C/96T, 512GB RAM, RTX 5090, Ubuntu 24.04, CUDA 13.0
管理者: 頓宮(ytongu) / 利用者: 丸山(ktomo)

## 絶対ルール
- 共通conda環境(bioinfo, umi_env, nanopore, rstudio, singlecell)を変更しない
- SSD容量を常に意識する。大容量データは作業中のみSSDに置く
- 長時間解析は必ずtmux内で実行する

## 出力ルール
- 全産物にタイムスタンプ: `TS=$(date +%Y%m%d_%H%M%S)`
- スクリプトと結果はペアで保存: `scripts/01_xxx.sh` → `results/01_xxx/`
- スクリプト冒頭に目的・入力・出力を記載、`set -euo pipefail`
- ログは `logs/` にタイムスタンプ付きで保存

## ディレクトリ構成
```
~/projects/YYYYMMDD_名前/
├── scripts/   results/   raw/   logs/
├── README.md   CLAUDE.md
```

## 容量管理・クリーンアップ
- 完了後: `archive-analysis .` でNAS保存＋SSD解放
- 確認: `df -h /home/ktomo` / `du -sh ~/projects/*`
- 中間産物は削除ではなくアーカイブ: `archive/` ディレクトリに移動
- スクリプトは上書きしない: 修正時は新版を作成、旧版はarchiveに移動

## conda
- 共通環境は変更禁止
- 試したいツール → `conda create -n my_test python=3.11`（使用後は削除）

## セッション運用
- タスク間で `/clear` してコンテキストをリセットする
- 同じ修正を2回指摘したら `/clear` でやり直す
- ラボノート自動生成: セッション終了時に `logs/lab_notebook_YYYYMMDD_HHMMSS.md` に出力

## 図作成ルール
- フォント: Arial or Helvetica（軸ラベル12-14pt、タイトル14-16pt、tick 10-12pt）
- PDF: Illustrator編集可能（matplotlib: `pdf.fonttype: 42`）
- PNG: 300dpi以上
- カラーブラインドフレンドリー
- 軸の範囲をデータに合わせて最適化

## Agent活用ルール

### Agent Team（優先的に使う）
- 独立した複数タスクを並列処理するときはAgent Teamを使う
- チームサイズ: 3-5人が最適
- ファイル競合を避ける: 各teammateに異なるファイル/ディレクトリを担当させる

### Sub-Agent（単発タスクに使う）
- 冗長な出力が出るタスクをメインから隔離する
- バックグラウンド実行で長時間タスクをブロックしない

## Discord連携（channels: discord）
- サーバー: `tongu-claude-labs` / チャンネル: `#k-tomo_server`
- プラグイン: `discord@claude-plugins-official`（要bun）
- 起動: `claude --channels plugin:discord@claude-plugins-official`
- 設定: `/discord:configure <BOT_TOKEN>`
- Discordからの指示もCLAUDE.mdルールに従う

## コンパクション時に保持
- 修正済みファイル一覧
- 実行コマンドとその結果
- 現在の解析プラン
- 未解決エラー
