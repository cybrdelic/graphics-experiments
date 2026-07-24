#!/usr/bin/env bash
set -euo pipefail

archive="causal-tree-lab-source.zip"
expected="a49fda402df6cacbfb829bbb502277ea94bd69ea99000c7ea17b812e1cfef5b3"

cat bundle/piece_* > "$archive"
printf '%s  %s\n' "$expected" "$archive" | sha256sum -c -
unzip -o "$archive"

echo "Expanded the complete Causal Tree Lab source tree."
