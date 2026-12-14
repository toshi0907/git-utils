# git-utils

Git の便利ツールをまとめるリポジトリです。

## ディレクトリ構成

```
git-utils/
├── cmd/        # 自作 Git サブコマンド (git-<name> 形式。PATH に通すと `git <name>` で実行可能)
├── hook/       # Git フック (各リポジトリの .git/hooks にシンボリックリンクして利用)
├── script/     # 単体で実行する補助スクリプト
├── install.sh  # セットアップ用スクリプト
└── .github/workflows/shellcheck.yml  # shellcheck による CI
```

## セットアップ

```sh
git clone https://github.com/toshi0907/git-utils.git ~/git-utils
cd ~/git-utils
./install.sh
```

`install.sh` は以下を案内します。

- `cmd/` を `PATH` に追加する設定（シェルの rc ファイルへ追記する行を表示）
- フックを各リポジトリに導入する方法

### cmd（自作コマンド）

`cmd/` 内の `git-<name>` という名前の実行ファイルは、`PATH` に通すことで
`git <name>` として呼び出せます。

```sh
export PATH="$HOME/git-utils/cmd:$PATH"
git hello   # cmd/git-hello が実行される
```

### hook（Git フック）

`hook/` には Git フック名（`pre-commit`、`commit-msg` など）のファイルを置きます。
使いたいリポジトリで `script/link-hooks.sh` を実行し、`.git/hooks` にシンボリックリンクを作成します。

```sh
cd /path/to/your-repo
~/git-utils/script/link-hooks.sh pre-commit   # 指定したフックだけ
~/git-utils/script/link-hooks.sh --all        # hook/ のすべてのフック
```

- 既存のフックがある場合はスキップします。`-f` を付けると `<name>.bak` に退避してから上書きします（`.bak` が既にある場合は `<name>.bak.<日時>`）。git-utils が以前作成したリンクは退避せずに置き換えます。
- `core.hooksPath` は使いません（設定すると `.git/hooks` が無視され、Git LFS などのフックが動かなくなるため）。`core.hooksPath` が設定されたリポジトリでは実行を中止します。
- リンクは絶対パスで作成されます。git-utils の場所を移動した場合は、各リポジトリで `-f` を付けて再実行してください。

### script（スクリプト）

`script/` には単体で実行するスクリプトを置きます。

```sh
~/git-utils/script/<script-name>.sh
```

## 追加ルール

- ファイルには実行権限を付与する（`chmod +x`）
- シェルスクリプトは先頭に `#!/usr/bin/env bash` と `set -euo pipefail` を記述する
- `cmd/` のファイル名は `git-<name>`（拡張子なし）とする
- `hook/` のファイル名は Git のフック名そのままとする
- シェルスクリプトは shellcheck の警告がない状態にする（PR 時に CI で自動チェック）
- 各ツールの説明は、ファイル先頭のコメントと、各ディレクトリの `README.md` に記載する
