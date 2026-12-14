#!/bin/sh
# Point a cask at a new GitHub release: ./bump.sh 1.8.0  (touchmouse is the only cask so far)
set -e
v="${1:?usage: ./bump.sh VERSION}"
cask=Casks/touchmouse.rb
sha=$(gh release download "v$v" -R zainalabidin85/macos-touchscreen -p "touchmouse-v$v-macos.dmg.sha256" -O - | cut -d' ' -f1)
[ ${#sha} -eq 64 ] || { echo "no checksum found for v$v"; exit 1; }
sed -i '' -e "s/^  version \".*\"/  version \"$v\"/" -e "s/^  sha256 \".*\"/  sha256 \"$sha\"/" "$cask"
git diff --stat
echo "Now: brew audit --cask --strict --online zainalabidin85/tap/touchmouse, then commit and push."
