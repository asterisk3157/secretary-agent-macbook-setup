# スマホからの操作(Remote Control)

ふだんは、スマホの Claude アプリから、この Mac で動いている Claude Code に話しかけて使います。Claude Code の Remote Control という機能を使います。

| 項目 | 内容 |
|---|---|
| できること | スマホの Claude アプリ(または claude.ai/code)から、この Mac の Claude Code のセッションに指示を送る。作業はこの Mac の上で、この Mac のファイルとツールを使って行われる |
| 必要なプラン | Claude の Pro、Max、Ultra、Team、Enterprise のいずれか。API キーでは使えない |
| 通信 | この Mac から Anthropic への HTTPS だけ。ポートを開ける必要はなく、Tailscale もなくてよい |
| 権限の確認 | Claude Code が許可を求めたときは、スマホに届く。答えるまで待ってくれる |

公式の説明:[Remote Control](https://code.claude.com/docs/ja/remote-control)、[スマホのアプリから使う](https://code.claude.com/docs/en/mobile)

## 作業フォルダの作成

エージェントに使わせるフォルダを1つ決めます。ここでは `~/work` にします。

```bash
mkdir -p ~/work
```

## はじめの1回

最初の1回だけ、ターミナルで起動して、確認に答えます。

1. ターミナルで `claude` を実行し、`/login` で claude.ai のアカウントにログインする(スマホのアプリと同じアカウント)
2. Claude Code を終わらせて、次を実行する

   ```bash
   cd ~/work && claude remote-control --name "MacBook"
   ```

3. 「Enable Remote Control?」と「Trust this folder?」に `y` で答える
4. スマホの Claude アプリの下のタブの「Code」を開く。「MacBook」にコンピューターの印と緑の点が付いていれば、つながっている

スマホから「MacBook」を選んで指示を送り、この Mac の上で返事が来れば使えます。確かめたら、ターミナルで Ctrl+C を押して止めます。

## 常に待ち受けにする

人がいなくても、Mac が起動したら Remote Control が自動で待ち受けるようにします。[scripts/](../scripts/) の `install-remote-control.sh` で、ログインしたときに起動し、落ちたら起動し直す設定を launchd に入れます。

```bash
bash scripts/install-remote-control.sh
```

`launchctl list | grep remote-control` で1行出て、スマホの「Code」に「MacBook」が緑の点付きで出ていれば動いています。記録は `~/Library/Logs/agent-workspace/remote-control.log` に出ます。

<details>
<summary>落ちたときの動き</summary>

- Mac がスリープすると切れて、起きると自動でつながり直す。[setup/01-macos-settings.md](01-macos-settings.md) でスリープは止めてある
- ネットが 10 分ほど切れると、`claude remote-control` は終わる。launchd が起動し直す
- メモリが 8GB なので、同時に動かすセッションは2つまでにしている(`--capacity 2`)。増やすときは `scripts/com.agent-workspace.remote-control.plist` の値を変える

</details>

## スマホの通知

Claude Code で `/config` を開き、「Push when actions required」をオンにすると、許可の確認や質問があるときにスマホへ通知が来ます。

## 気をつけること

- 会話の中身(指示、返事、ツールの動き)は、つないでいる間、Anthropic のサーバーにも保存されます。ファイルの中身と作業はこの Mac に残ります
- スマホからは、許可の確認をすべて飛ばすモード(Bypass permissions)は選べません
- Team と Enterprise のプランでは、組織の管理者が Remote Control を有効にしないと使えません
