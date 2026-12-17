#!/bin/bash
# Claude Code の Remote Control を、ログインしたときに起動し、落ちたら起動し直すよう launchd に登録する。
# 先に setup/04-remote-control.md の「はじめの1回」を済ませておく(初回の確認は launchd では答えられないため)。
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
workdir="${1:-$HOME/work}"
claude_bin="$(command -v claude || true)"
plist="$HOME/Library/LaunchAgents/com.agent-workspace.remote-control.plist"

if [ -z "$claude_bin" ]; then
  echo "claude が見つからない。setup/03-claude.md で Claude Code を入れてから実行する" >&2
  exit 1
fi

mkdir -p "$workdir" "$HOME/Library/LaunchAgents" "$HOME/Library/Logs/agent-workspace"
sed -e "s|__CLAUDE__|$claude_bin|" -e "s|__WORKDIR__|$workdir|" -e "s|__HOME__|$HOME|g" \
  "$here/com.agent-workspace.remote-control.plist" >"$plist"
plutil -lint "$plist" >/dev/null

launchctl bootout "gui/$(id -u)" "$plist" 2>/dev/null || true
launchctl bootstrap "gui/$(id -u)" "$plist"
echo "登録した。作業フォルダ: $workdir、記録: ~/Library/Logs/agent-workspace/remote-control.log"
