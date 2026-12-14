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
  - `//` と `#` は、行頭または空白の直後にあるものだけをコメント記号とみなします（`https://todo.example.com` のような URL を誤検知しないため）。`foo();// TODO` のように空白を挟まないコメントは検出しません
  - `/*` と `<!--` は位置を問わず、`*` は行頭（インデント可）にあるものをコメント記号とみなします
  - `todos` のように後ろに英数字や `_` が続く語は対象外です
- origin 以外のリモートへの push と、ブランチ削除の push はチェックしません
- チェック自体に失敗した場合も push を中止します
- 一時的にチェックを飛ばすには `git push --no-verify` を使います
