# macOS の設定

付けっぱなしで動かし続けるための設定です。どの Mac でも同じです。

## スリープの停止

ターミナルで次を実行します。電源につないでいるときも、バッテリーのときも、スリープしなくなります。

```bash
sudo pmset -a sleep 0 disksleep 0 displaysleep 0 standby 0 hibernatemode 0 powernap 0
```

`pmset -g` を実行して、`sleep` と `displaysleep` が 0 になっていれば設定できています。

ノートの Mac は、ふたを閉じるとスリープします。ふたは開けたまま、画面の明るさを 0 にして置きます。

## 自動ログイン

停電や更新で再起動したあと、誰もいなくてもログインした状態に戻すための設定です。Claude の画面の操作は、ログインした状態でないと動きません。

1. 「システム設定」→「プライバシーとセキュリティ」→「FileVault」を切る(FileVault が入っていると自動ログインを選べない)
2. 「システム設定」→「ユーザとグループ」→「自動ログイン」で、自分のユーザーを選ぶ

FileVault を切って自動ログインにすると、Mac を盗まれたときに、ストレージの中身を読まれるうえ、ログインしたままの Claude、Chrome、Tailscale もそのまま使われます。パスワードや鍵は、この Mac に置きすぎないようにします。
盗まれたときは、別の機械から次のログインを切ります。

- Tailscale:管理画面(https://login.tailscale.com/admin/machines)で、この Mac を消す
- Claude:claude.ai の設定で、この Mac のログインを切る
- Chrome:Google アカウントの「セキュリティ」→「お使いのデバイス」で、この Mac からログアウトする

## 自動の更新の停止

```bash
sudo defaults write /Library/Preferences/com.apple.SoftwareUpdate AutomaticallyInstallMacOSUpdates -bool false
```

アプリ(Chrome、Claude)の更新は止めません。macOS の更新はセキュリティの直しも含むので、月に1回は「システム設定」→「一般」→「ソフトウェアアップデート」を見て、自分で入れます。

## 画面の通知とロックの停止

- 「システム設定」→「ロック画面」で、「スクリーンセーバを開始」と「ディスプレイがオフのときにパスワードを要求」を「しない」にする
- 「システム設定」→「通知」で、「おやすみモード」を常にオンにする(エージェントの操作中に通知が画面をふさがないようにする)
