# 秘書エージェント向け MacBook セットアップマニュアル

このマニュアルは、家に置いたままの MacBook を、秘書エージェント(Claude)が使う専用のパソコンにするための手順です。人は画面を開かず、離れたところから操作します。

## できること

| 機能 | 説明 |
|---|---|
| ブラウザの操作 | Claude in Chrome で、エージェントが Chrome を操作する |
| アプリの操作 | Claude のデスクトップアプリから、エージェントが Mac のアプリを操作する |
| コードの作業 | Claude Code で、ターミナルの作業を任せる |
| 離れたところからの操作 | Tailscale で家の外からつなぎ、画面共有と SSH で操作する |
| 付けっぱなしの運用 | スリープしない、自動でログインする、充電を 80% で止める |

## 使う前提

- 処理は1つずつ順番に流す。エージェントを同時にいくつも動かしたり、Chrome のタブを何枚も開いたりしない
- 遅くてもよい。メモリが足りない分は macOS がストレージにスワップする
- `setup/` はどの Mac でも同じ手順にしてある。機種ごとの話は `machines/` に分けてあるので、Mac mini などに移すときは `setup/` をもう一度進める

## 手順

最初に、使う機種のページで OS を入れます。そのあと `setup/` を番号順に進めます。

- 機種ごとの準備:
  - MacBook Pro (Retina, 13-inch, Early 2015):[machines/macbookpro-2015.md](machines/macbookpro-2015.md)
- macOS の設定:[setup/01-macos-settings.md](setup/01-macos-settings.md)
- 離れたところからの操作:[setup/02-remote-access.md](setup/02-remote-access.md)
- Claude の導入:[setup/03-claude.md](setup/03-claude.md)
- 見張りのスクリプト:[scripts/](scripts/)
