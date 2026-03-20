# mac-claude-setup

Claude Code セットアップテンプレート（macOS + マルチマシンDiscord連携対応）。

## 構成

```
.
├── CLAUDE.md          # ローカルMac用グローバルルール → ~/.claude/CLAUDE.md
├── settings.json      # フック・環境変数設定
├── setup.sh           # 自動配置スクリプト
└── servers/
    ├── nig/CLAUDE.md   # NIG スパコン用ルール
    └── ktomo/CLAUDE.md # ktomo-ws 用ルール
```

## セットアップ

```bash
git clone https://github.com/rce13/mac-claude-setup.git
cd mac-claude-setup
chmod +x setup.sh
./setup.sh
```

## マルチマシン Discord 構成

Discordサーバー「tongu-lab」で3台のマシンを個別Botで操作する。

| マシン | Bot名 | チャンネル | スペック |
|--------|--------|-----------|---------|
| ローカルMac | `claude-ytongu-mac` | `#mac` | M2 Max, 64GB RAM |
| NIG スパコン | `claude-ytongu-nig` | `#nig` | EPYC 9654 x2 (192C), 1.5TB RAM |
| ktomo-ws | `claude-ktomo-ws` | `#ktomo` | Xeon6 48C, 512GB RAM, RTX 5090 |

## Discord Bot セットアップ（各マシン共通）

1. [Discord Developer Portal](https://discord.com/developers/applications) でアプリ作成
2. Bot → Message Content Intent を ON
3. トークンを取得
4. OAuth2 URL Generator で `bot` スコープ + 権限を選択してサーバーに招待
5. Claude Code で設定:
   ```bash
   claude --channels plugin:discord@claude-plugins-official
   /discord:configure <BOT_TOKEN>
   /discord:access pair <code>
   ```

## 主な機能

- **出力規約**: タイムスタンプ付き、スクリプト/結果ペア保存
- **図作成ルール**: Arial, pdf.fonttype:42, 300dpi, カラーブラインドフレンドリー
- **Agent活用**: Agent Team / Sub-Agent の使い分けガイド
- **Discord連携**: マシンごとの個別Bot + チャンネル分離
- **セッション管理**: 自動ラボノート生成（Stopフック）
- **容量管理**: アーカイブ運用ルール

## 参考

- [rce13/ws-claude-setup](https://github.com/rce13/ws-claude-setup) — Linux WS 版（元テンプレート）
- [Discord Plugin README](https://github.com/anthropics/claude-plugins-official/blob/main/external_plugins/discord/README.md)
