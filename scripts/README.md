# 見張りのスクリプト

10分ごとに次の3つを確かめ、問題があれば `~/Library/Logs/agent-workspace/watchdog.log` に書きます。

| 確かめること | 問題のとき |
|---|---|
| AlDente が動いているか | 起動し直して、記録に残す |
| ストレージの空きが 20GB 以上か | 記録に残す |
| 電池が 85% を超えていないか | 記録に残す(充電の上限が効いていない) |

## 登録

```bash
bash scripts/install.sh
```

`launchctl list | grep agent-workspace` で1行出れば登録できています。
