#!/bin/sh
# Usage: sh bump-version.sh NEWVERSION  (updates version.json and the APP_V in each game)
set -e
[ -n "$1" ] || { echo "give a version"; exit 1; }
printf '{"v":"%s"}\n' "$1" > version.json
for f in sky-climb/index.html sight-words/index.html; do sed -i "s/var APP_V='[^']*'/var APP_V='$1'/" "$f"; done
