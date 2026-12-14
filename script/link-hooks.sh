#!/usr/bin/env bash
# link-hooks.sh - git-utils の hook/ にあるフックを、現在のリポジトリの .git/hooks にシンボリックリンクする
#
# Usage: link-hooks.sh [-f] <hook-name>...
#        link-hooks.sh [-f] --all
#   -f     既存のフックがあっても上書きする（既存ファイルは <name>.bak に退避）
#   --all  hook/ にあるすべてのフックをリンクする
set -euo pipefail

usage() {
  sed -n '4,7p' "$0" | sed 's/^# \{0,1\}//'
}

HOOK_SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")/../hook" && pwd)"

force=0
all=0
hooks=()
for arg in "$@"; do
  case "$arg" in
    -f) force=1 ;;
    --all) all=1 ;;
    -h|--help) usage; exit 0 ;;
    -*) echo "unknown option: $arg" >&2; usage >&2; exit 1 ;;
    */*) echo "error: フック名に / は使えません: $arg" >&2; exit 1 ;;
    *) hooks+=("$arg") ;;
  esac
done

if [ "$all" -eq 1 ]; then
  for f in "$HOOK_SRC"/*; do
    name="$(basename "$f")"
    [ "$name" = "README.md" ] && continue
    [ -f "$f" ] && hooks+=("$name")
  done
  if [ "${#hooks[@]}" -eq 0 ]; then
    echo "error: hook/ にフックがありません" >&2
    exit 1
  fi
fi

if [ "${#hooks[@]}" -eq 0 ]; then
  usage >&2
  exit 1
fi

# core.hooksPath が設定されていると .git/hooks は使われないため中止する
hooks_path="$(git config core.hooksPath || true)"
if [ -n "$hooks_path" ]; then
  echo "error: core.hooksPath が設定されています ($hooks_path)。.git/hooks のフックは使われないため中止します" >&2
  exit 1
fi

# `git rev-parse --git-path hooks` は core.hooksPath の影響を受けるため、
# 共通 git ディレクトリ配下の hooks を直接使う（worktree でも本体の hooks を使う）
common_dir="$(git rev-parse --git-common-dir)"
dest_dir="$(cd "$common_dir" && pwd)/hooks"
mkdir -p "$dest_dir"

for name in "${hooks[@]}"; do
  src="$HOOK_SRC/$name"
  dest="$dest_dir/$name"
  if [ ! -f "$src" ]; then
    echo "skip: $name (hook/ に存在しません)" >&2
    continue
  fi
  if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
    echo "ok:   $name (リンク済み)"
    continue
  fi
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    if [ "$force" -eq 0 ]; then
      echo "skip: $name (既存のフックがあります。上書きする場合は -f)" >&2
      continue
    fi
    backup="$dest.bak"
    if [ -e "$backup" ] || [ -L "$backup" ]; then
      backup="$dest.bak.$(date +%Y%m%d%H%M%S)"
    fi
    mv "$dest" "$backup"
    echo "backup: $dest -> $backup"
  fi
  chmod +x "$src"
  ln -s "$src" "$dest"
  echo "link: $dest -> $src"
done
