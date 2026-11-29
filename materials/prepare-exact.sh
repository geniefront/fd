#!/usr/bin/env bash
set -euo pipefail
target="${1:-$HOME/Documents/GitHub/fd-extension-workshop}"
commit="b2a287b3993768e0ec52f0852916917f23fb2a38"
if [[ -e "$target" || -L "$target" ]]; then
  printf 'Already exists: %s\nChoose a new checkout directory.\n' "$target" >&2
  exit 1
fi
git init --quiet "$target"
git -C "$target" remote add origin https://github.com/sharkdp/fd.git
git -C "$target" fetch --no-tags --depth=1 origin "$commit"
git -C "$target" switch --create workshop-base "$commit"
test "$(git -C "$target" rev-parse HEAD)" = "$commit"
printf 'Repository: %s\n' "$target"
