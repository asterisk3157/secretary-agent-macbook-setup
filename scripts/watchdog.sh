#!/bin/bash
# AlDente が動いているか、ストレージの空きと電池の残りを10分ごとに確かめる。
# launchd(com.agent-workspace.watchdog.plist)から呼ばれる。

LOG="$HOME/Library/Logs/agent-workspace/watchdog.log"
MIN_FREE_GB=20
MAX_BATTERY=85

mkdir -p "$(dirname "$LOG")"
now() { date '+%Y-%m-%d %H:%M:%S'; }

# AlDente が落ちていれば起動し直す(この機種にしか入っていなければ何もしない)
if [ -d "/Applications/AlDente.app" ] && ! pgrep -x AlDente >/dev/null; then
  echo "$(now) AlDente が止まっていたので起動した" >>"$LOG"
  open -g -a AlDente
fi

# ストレージの空き
free_gb=$(df -g / | awk 'NR==2 {print $4}')
if [ "$free_gb" -lt "$MIN_FREE_GB" ]; then
  echo "$(now) ストレージの空きが ${free_gb}GB" >>"$LOG"
fi

# 電池が上限を超えて充電されていないか
battery=$(pmset -g batt | grep -Eo '[0-9]+%' | head -1 | tr -d '%')
if [ -n "$battery" ] && [ "$battery" -gt "$MAX_BATTERY" ]; then
  echo "$(now) 電池が ${battery}%。充電の上限が効いていない" >>"$LOG"
fi
