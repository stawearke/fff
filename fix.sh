#!/usr/bin/env bash
# Run from the top folder of the cloned repo
set -e
for f in *.java; do
  pkg=$(sed -n 's/^package \([A-Za-z0-9_.]*\);.*/\1/p' "$f" | head -1)
  root=src/main/java
  case "$f" in *Test.java|HTTPFetcher.java) root=src/test/java ;; esac
  dir="$root/${pkg//./\/}"
  mkdir -p "$dir" && git mv "$f" "$dir/"
done
mkdir -p src/main/resources docker
git mv index.html src/main/resources/
git mv init.sql config.json docker/
