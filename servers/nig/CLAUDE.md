# NIG スパコン（一般解析区画）共通ルール

## マシン
NIG スーパーコンピュータ 一般解析区画
- Type 1 (50台): AMD EPYC 9654 x2 (192C), 1,536GB RAM, 30TB NVMe SSD
- Type 2 (28台): AMD EPYC 7702 x2 (128C), 512GB RAM
- ネットワーク: InfiniBand HDR100/4xEDR (100Gbps)
- ストレージ: 大規模ストレージ 10PB
- ジョブスケジューラ: Grid Engine (qsub)
利用者: 頓宮(ytongu)

## 絶対ルール
- ホームディレクトリの容量制限を意識する（`quota`で確認）
- 大容量データは `/lustre` や一時領域を使用する
- 長時間ジョブは必ず `qsub` でジョブ投入する（ログインノードで重い計算をしない）
- 共有環境のモジュール・ソフトウェアを変更しない

## 出力ルール
- 全産物にタイムスタンプ: `TS=$(date +%Y%m%d_%H%M%S)`
- スクリプトと結果はペアで保存: `scripts/01_xxx.sh` → `results/01_xxx/`
- スクリプト冒頭に目的・入力・出力を記載、`set -euo pipefail`
- ログは `logs/` にタイムスタンプ付きで保存
- qsubスクリプトには `#$ -N ジョブ名` `#$ -o logs/` `#$ -e logs/` を付ける

## ディレクトリ構成
```
~/projects/YYYYMMDD_名前/
├── scripts/   results/   raw/   logs/
├── README.md   CLAUDE.md
```

## 容量管理
- 確認: `quota` / `du -sh ~/projects/*`
- 解析完了後は結果をローカルまたはNASに転送し、スパコン上の中間ファイルを削除
- 中間産物は `archive/` に移動してから削除

## 環境
- `module load` でソフトウェアを読み込む
- 個人用conda環境: `~/miniconda3` に作成可能
- singularity コンテナも利用可能

## セッション運用
- タスク間で `/clear` してコンテキストをリセットする
- ラボノート: `logs/lab_notebook_YYYYMMDD_HHMMSS.md` に要約を出力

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
- サーバー: `tongu-claude-labs` / チャンネル: `#nig_server`
- プラグイン: `discord@claude-plugins-official`（要bun）
- 起動: `claude --channels plugin:discord@claude-plugins-official`
- 設定: `/discord:configure <BOT_TOKEN>`
- Discordからの指示もCLAUDE.mdルールに従う

## コンパクション時に保持
- 修正済みファイル一覧
- 実行コマンドとその結果（qsub ジョブID含む）
- 現在の解析プラン
- 未解決エラー
