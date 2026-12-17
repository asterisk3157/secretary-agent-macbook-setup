# MacBook Pro (Retina, 13-inch, Early 2015)

この機種で、エージェント用ワークスペースを動かすための準備です。

## 機体

| 項目 | 値 |
|---|---|
| 機種 | MacBook Pro (Retina, 13-inch, Early 2015)、MacBookPro12,1 |
| CPU | Intel Core i5 2.7GHz(2コア) |
| メモリ | 8GB。基板に付いているので増やせない |
| ストレージ | 128GB |
| 端子 | Thunderbolt 2 ×2、USB-A ×2、HDMI、SD カード |
| OS | macOS Sequoia(OpenCore Legacy Patcher で入れたもの。公式の対応は Monterey まで) |

## 既知の不具合

| 不具合 | 症状 | 対処 |
|---|---|---|
| 画面 | 本体が冷えていると、横じまのノイズが乗って表示が固まる。温まると直る。本体は動いたまま | 画面を開かない使い方なら影響しない。画面が要る作業(起動ディスクの選択など)は、温まってからするか、HDMI で外部モニターにつなぐ |
| AlDente | たまにアプリが落ちて、充電が 100% まで進む | [scripts/watchdog.sh](../scripts/watchdog.sh) が10分ごとに確かめて、落ちていれば起動し直す |
| ストレージ | 128GB しかない。空きが減るとスワップできなくなり固まる | 空きを常に 20GB 以上残す。見張りのスクリプトが、空きが減ると記録に残す |

## OS が Sequoia の理由

Chrome は Chrome 151(2026年7月)から macOS 13 以上が必要になり、Monterey では更新されません。Claude in Chrome を使うには、新しい Chrome が要ります。
OpenCore Legacy Patcher(OCLP)を使うと、この機種にも Sequoia が入ります。OCLP の安定版(2.5.1)は Sequoia まで対応しています。2026年12月の時点では、OCLP 2.5.1 と Sequoia 15.8.4 の組み合わせで入れています。

## Sequoia の入れ方

ストレージを消して入れ直す手順です。始める前に、残したいデータを別の場所にコピーしておきます。

用意するもの:
- 16GB 以上の USB メモリ(中身は消える)
- インターネット(Wi-Fi)
- できれば HDMI でつなげるモニター(画面が冷えて固まったときのため)

### 1. OCLP のダウンロード

GitHub の [dortania/OpenCore-Legacy-Patcher のリリース](https://github.com/dortania/OpenCore-Legacy-Patcher/releases) から、最新の安定版の `OpenCore-Patcher.pkg` を入れます。プレリリース(3.0.0 の RC など)は使いません。

### 2. インストール用 USB メモリの作成

1. OCLP を開き、「Create macOS Installer」→「Download macOS Installer」で、macOS Sequoia の最新版を選ぶ(15GB ほどダウンロードする)
2. ダウンロードが終わったら、USB メモリを選んで書き込む
3. 続けて出る確認で、「Build and Install OpenCore」を USB メモリに入れる

<details>
<summary>別の Mac で USB メモリを作る場合</summary>

画面が固まって MacBook で作業しにくいときは、別の Mac(Apple シリコンでもよい)で USB メモリを作れます。

1. 作業する Mac で、Sequoia のインストーラーを落とす。`softwareupdate --list-full-installers` で版を見て、`softwareupdate --fetch-full-installer --full-installer-version 15.8.4` のように落とす(`/Applications/Install macOS Sequoia.app` ができる)
2. OCLP を入れて開き、「Settings」の「Target Model」を **MacBookPro12,1** にする。作業する Mac のままだと、MacBook が起動しない OpenCore ができる
3. 「Create macOS Installer」→「Use existing installer」で、落としたインストーラーを選んで USB メモリに書き込み、続けて OpenCore も USB メモリに入れる

OCLP の pkg を入れると、アプリは `/Library/Application Support/Dortania/` に入り、`/Applications` には別名が置かれます。Launchpad に出ないときは、`open -a /Applications/OpenCore-Patcher.app` で開きます。

</details>

### 3. USB メモリからの起動とインストール

1. Option キーを押したまま再起動し、「EFI Boot」を選ぶ
2. OpenCore の画面で「Install macOS Sequoia」を選ぶ
3. ディスクユーティリティで「表示」→「すべてのデバイスを表示」を選び、いちばん上の内蔵のディスクを、名前「Macintosh HD」、フォーマット「APFS」、方式「GUID パーティションマップ」で消去する(前の macOS とリカバリの領域もまとめて消える)
4. 「macOS Sequoia をインストール」を選び、入れる先に「Macintosh HD」を選ぶ。途中で何回か再起動する。USB メモリは抜かない(30〜40 分)

### 4. インストール後の仕上げ

1. 初期設定を済ませてログインすると、OCLP が開き、Root Patch(グラフィック、Wi-Fi、カメラ)を自動で当てる。「Post-Install Root Patch」を開いて「Revert first to update or reinstall OCLP patches」と出ていれば、もう当たっている。「Revert Root Patches」は押さない
2. OCLP の「Build and Install OpenCore」で、**内蔵のディスク**の EFI に OpenCore を入れる
3. USB メモリを取り出してから再起動し、そのまま Sequoia が起動すれば完了

Root Patch を当てると、macOS の保護(SIP)の一部がゆるみ、ふつうの Mac より守りが弱くなります。この Mac には、大事なデータやふだん使いのアカウントを置かないようにします。

インストール直後は Wi-Fi が使えないことがあります。Root Patch を当てると直ります。それまでは、iPhone を USB でつないでインターネット共有を使います。

<details>
<summary>macOS の更新の注意</summary>

Sequoia の中の小さな更新(15.x)は、Root Patch がはずれることがあります。更新したあとに OCLP が Root Patch を当て直すよう聞いてくるので、当て直して再起動します。
自動で更新されると、無人のまま Wi-Fi が切れて戻せなくなるので、自動の更新は切っておきます([setup/01-macos-settings.md](../setup/01-macos-settings.md))。Tahoe(26)へは上げません。

</details>

## 充電の上限(AlDente)

24時間電源につないだまま 100% にしておくと、バッテリーが膨らむおそれがあります。この機種は、バッテリーを外すと CPU がとても遅くなるので、外さずに充電を 80% で止めます。

1. [AlDente](https://apphousekitchen.com/) を入れ、充電の上限を 80% にする
2. AlDente の設定で、ログイン時に起動するようにする
3. [scripts/](../scripts/) の見張りを入れる

うまくいったかは、メニューバーの電池の表示が 80% 前後で止まっていることで分かります。
