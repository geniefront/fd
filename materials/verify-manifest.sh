#!/usr/bin/env bash
set -euo pipefail

bin=./target/debug/fd
"$bin" --no-ignore --color never --type file --base-directory .workshop/site \
  --extension js --extension map --exclude-extension .min.js --exclude-extension MAP |
  LC_ALL=C sort > .workshop/after.txt
diff -u .workshop/expected-after.txt .workshop/after.txt
cat .workshop/after.txt
printf 'Asset review manifest verified.\n'
