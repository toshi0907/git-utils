# hook

Git フックを置くディレクトリです。ファイル名は Git のフック名（`pre-commit`、`commit-msg` など）にします。

使いたいリポジトリで `script/link-hooks.sh` を実行すると、`.git/hooks` にシンボリックリンクが作成されます。

```sh
cd /path/to/your-repo
/path/to/git-utils/script/link-hooks.sh pre-commit   # 指定したフックだけ
/path/to/git-utils/script/link-hooks.sh --all        # すべてのフック
```

## フック一覧

| フック | 説明 |
| --- | --- |
| `pre-push` | origin への push 時、push するコミットに TODO コメントが残っていれば push を中止する |

## pre-push

origin への push 時に、push するコミットのファイル全体をチェックし、TODO コメントが残っていれば push を中止します（差分だけではなく、既存のファイルも対象です）。

- コメント記号の直後にある `todo` を、大文字小文字を区別せずに検出します
  - コメント記号: `//`（`///` など連続も可）、`#`（`##` など連続も可）、`/*`（`/**` など）、`<!--`、行頭（インデント可）の `*`
  - 行頭の `*` 以外のコメント記号は、直前が行頭か、英数字・`_` `.` `/` `:` 以外の文字であるものだけを対象にします（`https://todo.example.com` や `src/*todo*` を誤検知しないため）
  - `todo` の直後が空白・`:` `(` `*` `!` `,` `;` のいずれか、`. ` （ピリオド＋空白）、`-->`、または行末のものだけを対象にします（`#todo-list` のような CSS セレクタや `todos` のような別の語を誤検知しないため）
  - 既知の制限: `#todo` の後ろに空白と `{` が続く CSS セレクタや、本文中の `#todo` ハッシュタグは検出されます
- origin 以外のリモートへの push と、ブランチ削除の push はチェックしません
- チェック自体に失敗した場合も push を中止します
- 一時的にチェックを飛ばすには `git push --no-verify` を使います
