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

[hook] フックを使う場合は以下を実行してください:

  git config --global core.hooksPath "${ROOT}/hook"   # 全リポジトリ
  git config core.hooksPath "${ROOT}/hook"            # 現在のリポジトリのみ

MSG
