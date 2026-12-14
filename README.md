# git-utils

Git の便利ツールをまとめるリポジトリです。

## ディレクトリ構成

```
git-utils/
├── cmd/        # 自作 Git サブコマンド (git-<name> 形式。PATH に通すと `git <name>` で実行可能)
├── hook/       # Git フック (core.hooksPath に指定して利用)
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
- フックを使う場合の `core.hooksPath` の設定方法

### cmd（自作コマンド）

`cmd/` 内の `git-<name>` という名前の実行ファイルは、`PATH` に通すことで
`git <name>` として呼び出せます。

```sh
export PATH="$HOME/git-utils/cmd:$PATH"
git hello   # cmd/git-hello が実行される
```

### hook（Git フック）

`hook/` には Git フック名（`pre-commit`、`commit-msg` など）のファイルを置きます。

```sh
# 特定のリポジトリで使う
git config core.hooksPath ~/git-utils/hook

# すべてのリポジトリで使う
git config --global core.hooksPath ~/git-utils/hook
```

> **注意:** `core.hooksPath` を設定すると、各リポジトリの `.git/hooks` は使われなくなります。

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
