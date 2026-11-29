#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

rm -rf public
mkdir -p public

cp index.html ejemplo_panama.csv public/
cp -R css js assets public/

for f in robots.txt _headers MANUAL.md; do
  if [ -f "$f" ]; then
    cp "$f" public/
  fi
done

echo "public/ listo:"
find public -type f | wc -l
