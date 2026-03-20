# ytongu-mac 共通ルール

## マシン
ytongu-mac: Apple M2 Max, 64GB RAM, macOS Sonoma 14.4.1, 1.8TB SSD
管理者・利用者: 頓宮(yoshiyasutongu)

## 絶対ルール
- SSD容量を常に意識する。大容量データは作業中のみローカルに置く
- 長時間解析は必ずtmux内で実行する
- 既存の仮想環境(venv)やbrewパッケージを壊さない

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
- 確認: `df -h /` / `du -sh ~/projects/*`
- 中間産物は削除ではなくアーカイブ: `archive/` ディレクトリに移動
- アーカイブ構成: `archive/{解析名}_{YYYYMMDD_HHMMSS}/` に分けて格納
- スクリプトは上書きしない: 修正時は新しいタイムスタンプ付きファイルを作成し、旧版はarchiveに移動
- 図の古いバージョン: 最終版確定時に古いタイムスタンプ版をarchiveに移動

## 仮想環境
- プロジェクトごとに `python -m venv venv` で作成
- R: `/opt/homebrew/opt/r/bin/Rscript` を使用
- 試したいツール → 専用venvを作成（使用後は削除可）

## セッション運用
- タスク間で `/clear` してコンテキストをリセットする
- 同じ修正を2回指摘したら `/clear` でやり直す
- ラボノート: 長い解析タスクの区切りに `logs/lab_notebook_YYYYMMDD_HHMMSS.md` に要約を出力
  - 内容: 日付、目的、実行内容、結果、生成ファイル一覧、未解決事項

## 図作成ルール
- フォント: Arial or Helvetica、大きめ（軸ラベル12-14pt、タイトル14-16pt、tick 10-12pt）
- PDF: Illustrator編集可能（テキストをアウトライン化しない。matplotlib: `pdf.fonttype: 42`）
- PNG: 300dpi以上
- カラーブラインドフレンドリー
- 軸の範囲をデータに合わせて調整し、無駄な空白を排除する
- スクリプトと図を同じ結果ディレクトリにペアで保存する

## Agent活用ルール

### Agent Team（優先的に使う）
- 独立した複数タスクを並列処理するときはAgent Teamを使う
- 例: データDL担当 / 前処理担当 / 文献調査担当を同時に走らせる
- チームサイズ: 3-5人が最適
- ファイル競合を避ける: 各teammateに異なるファイル/ディレクトリを担当させる
- teammateには十分なコンテキスト（目的・入出力・制約）を渡す

### Sub-Agent（単発タスクに使う）
- 冗長な出力が出るタスク（テスト実行、ログ解析）をメインから隔離する
- バックグラウンド実行で長時間タスクをブロックしない
- 調査系にはRead/Grep/Globのみ、実装系にはEdit/Writeも許可

### 使い分け
| 状況 | 手段 |
|------|------|
| 独立した3+タスクの並列実行 | Agent Team |
| 単発の調査/前処理を隔離 | Sub-Agent (background) |
| 反復修正、対話が必要な作業 | メイン会話で直接 |

## Discord連携（channels: discord）

### マルチマシン構成
Discordサーバー「tongu-lab」で3台のマシンをBot経由で操作する。

| マシン | Bot名 | Discordチャンネル | 用途 |
|--------|--------|-------------------|------|
| ローカルMac (M2 Max) | `claude-ytongu-mac` | `#mac` | 手元の解析・図作成 |
| NIG スパコン | `claude-ytongu-nig` | `#nig` | 大規模計算・ゲノム解析 |
| ktomo-ws (Xeon6+RTX5090) | `claude-ktomo-ws` | `#ktomo` | GPU解析・共有WS |

各マシンのCLAUDE.md: https://github.com/rce13/mac-claude-setup/tree/main/servers/

### セットアップ（各マシン共通）
- プラグイン: `discord@claude-plugins-official`（要bun）
- 起動: `claude --channels plugin:discord@claude-plugins-official`
- 設定: `/discord:configure <BOT_TOKEN>`
- ペアリング: BotにDMでコードを送信 → `/discord:access pair <code>`

### 運用ルール
- セットアップ後は必ず allowlist モードに切り替える（`/discord:access`）
- Discordからの指示もCLAUDE.mdルールに従う（タイムスタンプ、ディレクトリ構成等）
- 添付ファイルは自動ダウンロードされない → 必要時に `download_attachment` で取得
- 大きなコード出力はファイルとして添付（`reply` の attachments 機能）
- 解析結果の図はPDF/PNGを添付して共有する
- マシン間でデータ転送が必要な場合はDiscord経由ではなくscp/rsyncを使う

### 利用可能ツール
| ツール | 用途 |
|--------|------|
| `reply` | メッセージ送信（スレッド対応、ファイル添付可、最大10ファイル/25MB） |
| `react` | 絵文字リアクション |
| `edit_message` | 送信済みメッセージの編集 |
| `fetch_messages` | チャンネルの直近メッセージ取得（最大100件） |
| `download_attachment` | 添付ファイルのダウンロード |

## コンパクション時に保持
- 修正済みファイル一覧
- 実行コマンドとその結果
- 現在の解析プラン
- 未解決エラー
