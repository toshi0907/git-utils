# cmd

自作の Git サブコマンドを置くディレクトリです。

`git-<name>` という名前の実行ファイルを `PATH` に通すと、`git <name>` として実行できます。

## コマンド一覧

| コマンド | 説明 |
| --- | --- |
| `git hello` | サンプルコマンド（動作確認用） |
| `git breakcommit` | 区切り用の空コミットを作成し、エディタでメッセージを編集する |
| `git fupset <1-99>` | fixup 番号（`<git-dir>/tn_fupindex`）を設定する |
| `git fupinc` | fixup 番号を 1 増やす（未設定なら 1、上限 99） |
| `git fupreset` | fixup 番号を削除する |
| `git hashpush [<remote> [<hash> [<push-branch>]]]` | 指定したコミットまでをリモートブランチへプッシュする（省略した引数は対話入力、最終確認あり） |
| `git hashpushnchk [<remote> [<hash> [<push-branch>]]]` | `git hashpush` の最終確認なし版 |

`git hashpush` / `git hashpushnchk` の注意点:

- リモートブランチが既に存在する場合は `--force-with-lease` を付けてプッシュします。
- 途中で `git checkout -f` を行うため、追跡中ファイルの未コミットの変更は失われます。
- `~/.config/git/myenv/git_pushbranch_ref.sh` があれば、最初に実行します。
