#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")"
file=be06a2b5-3680-4921-8454-d1dece3efbe6.dcm
hash=b6ee2ac028008a1be556de51128b84f638405894526ec8b3147339e19117cb9f
check() {
    if command -v sha256sum >/dev/null; then sha256sum -c -; else shasum -a 256 -c -; fi
}
if [[ -f "$file" ]]; then
    echo "$hash  $file" | check
    exit
fi
tmp=$(mktemp "./$file.XXXXXX")
trap 'rm -f "$tmp"' EXIT
curl -fLsS --retry 2 -o "$tmp" "https://idc-open-data.s3.us-east-1.amazonaws.com/843a2c87-d711-41bf-911d-456adaebb9e6/$file"
echo "$hash  $tmp" | check
mv "$tmp" "$file"
