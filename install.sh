#!/usr/bin/env bash
# git-utils のセットアップ案内
#
# Usage: ./install.sh
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# 実行権限を付与（README / .gitkeep は除く）
find "$ROOT/cmd" "$ROOT/hook" "$ROOT/script" -type f \
  ! -name 'README.md' ! -name '.gitkeep' -exec chmod +x {} +

cat <<MSG
git-utils: ${ROOT}

[cmd] 以下をシェルの設定ファイル (~/.bashrc, ~/.zshrc など) に追記してください:

  export PATH="${ROOT}/cmd:\$PATH"

[hook] フックを使う場合は、対象リポジトリで以下を実行してください:

  ${ROOT}/script/link-hooks.sh <hook-name>   # 例: pre-commit
  ${ROOT}/script/link-hooks.sh --all         # hook/ のすべてのフック

MSG
