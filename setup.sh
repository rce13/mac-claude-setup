#!/bin/bash
# Claude Code セットアップスクリプト (macOS)
# 用途: CLAUDE.md と settings.json を ~/.claude/ に配置する
set -euo pipefail

CLAUDE_DIR="$HOME/.claude"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "=== Claude Code Setup ==="
echo "対象: $CLAUDE_DIR"

# ~/.claude が無ければ作成
mkdir -p "$CLAUDE_DIR"

# CLAUDE.md の配置
if [ -f "$CLAUDE_DIR/CLAUDE.md" ]; then
    TS=$(date +%Y%m%d_%H%M%S)
    echo "既存の CLAUDE.md をバックアップ: CLAUDE.md.bak.$TS"
    cp "$CLAUDE_DIR/CLAUDE.md" "$CLAUDE_DIR/CLAUDE.md.bak.$TS"
fi
cp "$SCRIPT_DIR/CLAUDE.md" "$CLAUDE_DIR/CLAUDE.md"
echo "✓ CLAUDE.md を配置しました"

# settings.json のマージ（既存があれば手動マージを促す）
if [ -f "$CLAUDE_DIR/settings.json" ]; then
    echo "⚠ settings.json は既に存在します"
    echo "  既存: $CLAUDE_DIR/settings.json"
    echo "  新規: $SCRIPT_DIR/settings.json"
    echo "  手動でマージしてください"
else
    cp "$SCRIPT_DIR/settings.json" "$CLAUDE_DIR/settings.json"
    echo "✓ settings.json を配置しました"
fi

# bun のインストール確認
if ! command -v bun &> /dev/null; then
    echo ""
    echo "bun が見つかりません。Discordプラグインに必要です。"
    echo "インストール: curl -fsSL https://bun.sh/install | bash"
fi

# gh のインストール確認
if ! command -v gh &> /dev/null; then
    echo ""
    echo "gh (GitHub CLI) が見つかりません。"
    echo "インストール: brew install gh"
fi

echo ""
echo "=== セットアップ完了 ==="
echo ""
echo "次のステップ:"
echo "  1. Discord Bot を設定する場合:"
echo "     claude --channels plugin:discord@claude-plugins-official"
echo "     /discord:configure <BOT_TOKEN>"
echo "  2. プロジェクトを開始する場合:"
echo "     mkdir -p ~/projects/\$(date +%Y%m%d)_プロジェクト名/{scripts,results,raw,logs}"
