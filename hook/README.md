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
