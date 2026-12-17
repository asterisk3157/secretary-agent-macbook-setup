# スクリプト

どれも launchd に登録して、ログインしたあとに自動で動かします。記録は `~/Library/Logs/agent-workspace/` に出ます。

| スクリプト | すること | 登録 |
|---|---|---|
| `watchdog.sh` | 10分ごとに、AlDente、ストレージの空き、電池を確かめる | `bash scripts/install.sh` |
| Remote Control の待ち受け | `claude remote-control` を起動し、落ちたら起動し直す | `bash scripts/install-remote-control.sh` |

## 見張り(watchdog.sh)

| 確かめること | 問題のとき |
|---|---|
| AlDente が動いているか | 起動し直して、記録に残す |
| ストレージの空きが 20GB 以上か | 記録に残す |
| 電池が 85% を超えていないか | 記録に残す(充電の上限が効いていない) |

`launchctl list | grep agent-workspace.watchdog` で1行出れば登録できています。

## Remote Control の待ち受け

先に [setup/04-remote-control.md](../setup/04-remote-control.md) の「はじめの1回」を済ませます。作業フォルダは `~/work` です。別のフォルダにするときは、`bash scripts/install-remote-control.sh ~/別のフォルダ` のように渡します。

`launchctl list | grep agent-workspace.remote-control` で1行出れば登録できています。
