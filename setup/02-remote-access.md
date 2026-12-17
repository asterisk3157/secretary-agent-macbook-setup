# 離れたところからの操作

画面を開かずに、別のパソコンやスマホから操作するための設定です。

## Tailscale

家の外から、この Mac に直接つなぐために使います。画面共有と SSH に使います。スマホから Claude Code を使うだけなら([setup/04-remote-control.md](04-remote-control.md))、Tailscale は要りません。

1. [Tailscale](https://tailscale.com/download/mac) を入れて、自分のアカウントでログインする
2. Tailscale の設定で、ログイン時に起動するようにする
3. 管理画面(https://login.tailscale.com/admin/machines)で、この Mac の「Disable key expiry」を選ぶ(鍵の期限が切れて、つながらなくなるのを防ぐ)

操作する側のパソコンやスマホにも Tailscale を入れ、同じアカウントでログインします。

鍵の期限をなくすと、この Mac を盗まれたときに、同じアカウントのほかの機械(ふだん使いのパソコンやスマホ)にもつながれるおそれがあります。管理画面の「Access controls」で、この Mac にタグ(例:`tag:agent`)を付け、ほかの機械からこの Mac へはつなげて、この Mac からほかの機械へはつなげないようにします。

```json
{
  "tagOwners": { "tag:agent": ["autogroup:admin"] },
  "grants": [
    { "src": ["autogroup:member"], "dst": ["autogroup:member"], "ip": ["*"] },
    { "src": ["autogroup:member"], "dst": ["tag:agent"], "ip": ["*"] }
  ]
}
```

この内容で「Access controls」の設定を置き換えたあと、「Machines」でこの Mac の「Edit ACL tags」から `tag:agent` を付けます。ほかの決まりをすでに書いているときは、それに足します。
タグを付けた機械は `autogroup:member` に入らないので、この Mac からはどこにもつながりません。

## 画面共有

「システム設定」→「一般」→「共有」で、「画面共有」をオンにします。横の「i」を押し、「アクセスを許可」を「次のユーザのみ」にして、自分のユーザーだけを入れます。

画面共有は、Tailscale だけでなく、同じ Wi-Fi のほかの機械からもつなげます。家の外の Wi-Fi にはつながないようにします。

操作する側の Mac では、Finder の「移動」→「サーバへ接続」に `vnc://<Tailscale の名前>` を入れます。Windows やスマホからは、VNC のアプリでつなぎます。

本体の画面が壊れていても、画面共有では見えます。

### Windows からの画面共有

Windows には Mac の画面共有のアプリがないので、VNC のアプリを使います。

1. Mac の「画面共有」の「i」で、「VNC 使用者が画面を操作することを許可」をオンにし、VNC 用のパスワードを決める。パスワードは 8 文字までで、Mac のログインのパスワードとは別にする
2. Windows に Tailscale を入れ、同じアカウントでログインする
3. Windows に [RealVNC Viewer](https://www.realvnc.com/en/connect/download/viewer/)(無料)を入れる
4. RealVNC Viewer のアドレスの欄に、Mac の Tailscale の名前を入れて、つなぐ。VNC 用のパスワードを聞かれたら入れる

Mac のデスクトップが出て、マウスで操作できればつながっています。

VNC のアプリは、打ったキーを暗号化しないことがあります。Tailscale の中は暗号化されているので、Tailscale の名前でつなぎ、同じ Wi-Fi の IP アドレスではつながないようにします。

## SSH

「システム設定」→「一般」→「共有」で、「リモートログイン」をオンにします。横の「i」を押し、「アクセスを許可」を「次のユーザのみ」にして、自分のユーザーだけを入れます。

```bash
ssh <ユーザー名>@<Tailscale の名前>
```

ログインできれば設定できています。

### パスワードでのログインの停止

はじめのままだと、パスワードでもログインできます。SSH の鍵でログインできるようにしてから、パスワードでのログインを切ります。

1. 操作する側の機械で、鍵をこの Mac に送る

   ```bash
   ssh-copy-id <ユーザー名>@<Tailscale の名前>
   ```

2. この Mac で、パスワードでのログインを切る設定を置き、SSH を起動し直す

   ```bash
   printf 'PasswordAuthentication no\nKbdInteractiveAuthentication no\n' | sudo tee /etc/ssh/sshd_config.d/200-key-only.conf && sudo launchctl kickstart -k system/com.openssh.sshd
   ```

`ssh -o PubkeyAuthentication=no <ユーザー名>@<Tailscale の名前>` が `Permission denied` で断られれば、パスワードでのログインは切れています。
