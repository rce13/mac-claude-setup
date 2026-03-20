# mac-claude-setup

macOS 向け Claude Code セットアップテンプレート。

## 構成

| ファイル | 説明 |
|----------|------|
| `CLAUDE.md` | グローバルルール（`~/.claude/CLAUDE.md` に配置） |
| `settings.json` | フック・環境変数設定 |
| `setup.sh` | 自動配置スクリプト |

## セットアップ

```bash
git clone https://github.com/rce13/mac-claude-setup.git
cd mac-claude-setup
chmod +x setup.sh
./setup.sh
```

## 主な機能

- **出力規約**: タイムスタンプ付き、スクリプト/結果ペア保存
- **図作成ルール**: Arial, pdf.fonttype:42, 300dpi, カラーブラインドフレンドリー
- **Agent活用**: Agent Team / Sub-Agent の使い分けガイド
- **Discord連携**: `discord@claude-plugins-official` プラグインによるDiscord経由操作
- **セッション管理**: 自動ラボノート生成（Stopフック）
- **容量管理**: アーカイブ運用ルール

## Discord Bot セットアップ

1. [Discord Developer Portal](https://discord.com/developers/applications) でアプリ作成
2. Bot → Message Content Intent を ON
3. トークンを取得
4. OAuth2 URL Generator で `bot` スコープ + 必要な権限を選択してサーバーに招待
5. Claude Code で設定:
   ```bash
   claude --channels plugin:discord@claude-plugins-official
   /discord:configure <BOT_TOKEN>
   /discord:access pair <code>
   ```

## 参考

- [rce13/ws-claude-setup](https://github.com/rce13/ws-claude-setup) — Linux WS 版
- [Discord Plugin README](https://github.com/anthropics/claude-plugins-official/blob/main/external_plugins/discord/README.md)
