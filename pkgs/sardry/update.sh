#!/usr/bin/env bash
# source.json を最新の nightly に更新する
set -euo pipefail
cd "$(dirname "$0")"

base=https://github.com/sardry-dev/sardry/releases/download/nightly
version=$(curl -fsSL "$base/nightly.json" | sed -n 's/.*"version": *"\([0-9.]*+[0-9]*\)".*/\1/p')
[ -n "$version" ] || { echo "nightly.json からバージョンを読めませんでした" >&2; exit 1; }

hash=$(nix store prefetch-file --json --name sardry-nightly.deb \
  "$base/sardry-nightly_${version/+/%2B}-1_amd64.deb" | sed -n 's/.*"hash":"\([^"]*\)".*/\1/p')
[ -n "$hash" ] || { echo ".deb のハッシュを取得できませんでした" >&2; exit 1; }

printf '{\n  "version": "%s",\n  "hash": "%s"\n}\n' "$version" "$hash" > source.json
cat source.json
