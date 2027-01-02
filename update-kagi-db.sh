#!/bin/sh
# Sets the cask to the latest release of Kagi, or to the one given: ./update-kagi-db.sh [VERSION]
set -eu
cd "$(dirname "$0")"
cask=Casks/kagi-db.rb
releases=https://github.com/apitamr/kagi/releases
# The address of the latest release ends in its tag.
version=${1:-$(curl -fsSLI -o /dev/null -w '%{url_effective}' "$releases/latest" | sed 's|.*/v||')}
case $version in *[!0-9.]* | "") echo "not a version: $version" >&2; exit 1 ;; esac
grep -q "^  version \"$version\"" "$cask" && [ $# = 0 ] && { echo "$cask is at $version already"; exit 0; }
dmg=$(mktemp)
trap 'rm -f "$dmg"' EXIT
curl -fsSL "$releases/download/v$version/kagi-$version.dmg" -o "$dmg"
sum=$(shasum -a 256 "$dmg" | cut -d' ' -f1)
new=$(sed -e "s/^  version \".*\"/  version \"$version\"/" -e "s/^  sha256 \".*\"/  sha256 \"$sum\"/" "$cask")
printf '%s\n' "$new" > "$cask"
echo "$cask is at $version"
