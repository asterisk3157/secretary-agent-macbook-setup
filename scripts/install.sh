#!/bin/bash
# 見張りのスクリプトを ~/Library/Scripts に置き、10分ごとに動くよう launchd に登録する。
# ~/Desktop や ~/Documents に置くと、macOS の保護で launchd から読めないため、そこを避ける。
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
dest="$HOME/Library/Scripts/agent-workspace"
plist="$HOME/Library/LaunchAgents/com.agent-workspace.watchdog.plist"

mkdir -p "$dest" "$HOME/Library/LaunchAgents"
cp "$here/watchdog.sh" "$dest/watchdog.sh"
chmod +x "$dest/watchdog.sh"
sed "s|__SCRIPT__|$dest/watchdog.sh|" "$here/com.agent-workspace.watchdog.plist" >"$plist"

launchctl bootout "gui/$(id -u)" "$plist" 2>/dev/null || true
launchctl bootstrap "gui/$(id -u)" "$plist"
echo "登録した。記録は ~/Library/Logs/agent-workspace/watchdog.log"
