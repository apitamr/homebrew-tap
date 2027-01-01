#!/bin/sh
# Sets the formula to the latest release of gitseeker, or to the one given: ./update.sh [VERSION]
set -eu
cd "$(dirname "$0")"
formula=Formula/gitseeker.rb
releases=https://github.com/apitamr/gitseeker/releases
# The address of the latest release ends in its tag.
version=${1:-$(curl -fsSLI -o /dev/null -w '%{url_effective}' "$releases/latest" | sed 's|.*/v||')}
case $version in *[!0-9.]* | "") echo "not a version: $version" >&2; exit 1 ;; esac
sums=$(curl -fsSL "$releases/download/v$version/SHA256SUMS")
new=$(printf '%s\n' "$sums" | awk -v version="$version" '
  NR == FNR { sum[$2] = $1; next }
  /^ *url "/ { sub(/\/v[0-9.]*\//, "/v" version "/"); name = $2; gsub(/.*\/|"/, "", name) }
  /^ *sha256 "/ { if (length(sum[name]) != 64) exit 1; sub(/"[^"]*"/, "\"" sum[name] "\"") }
  { print }
' - "$formula")
printf '%s\n' "$new" > "$formula"
echo "$formula is at $version"
