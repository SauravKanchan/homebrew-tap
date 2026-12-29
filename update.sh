#!/bin/bash
# Points Formula/ramcap.rb at the newest ramcap release and prints its version.
# Prints nothing if the formula already has that version or a newer one.
set -euo pipefail

formula=Formula/ramcap.rb
repo=SauravKanchan/ramcap
file=ramcap-macos-arm64.tar.gz

# GitHub's "latest" release is never a draft or a pre-release.
tag=$(gh api "repos/$repo/releases/latest" --jq .tag_name)
[[ $tag =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "unexpected tag: $tag" >&2; exit 1; }
new=${tag#v}
old=$(sed -n 's|.*/download/v\([0-9.]*\)/.*|\1|p' "$formula")
[[ $old ]] || { echo "no version found in $formula" >&2; exit 1; }
[[ $(printf '%s\n' "$old" "$new" | sort -V | tail -n 1) != "$old" ]] || exit 0

tmp=$(mktemp -d)
trap 'rm -r "$tmp"' EXIT
curl -fsSL --retry 3 --output-dir "$tmp" --remote-name-all \
  "https://github.com/$repo/releases/download/$tag/$file" \
  "https://github.com/$repo/releases/download/$tag/$file.sha256"
sum=$(shasum -a 256 "$tmp/$file" | cut -d ' ' -f 1)
published=$(cut -d ' ' -f 1 "$tmp/$file.sha256")
[[ $sum == "$published" ]] || { echo "checksum of $file is $sum, but the release says $published" >&2; exit 1; }

sed -e "s|/download/v$old/|/download/$tag/|" -e "s|sha256 \".*\"|sha256 \"$sum\"|" "$formula" > "$tmp/formula"
cat "$tmp/formula" > "$formula"
echo "$new"
