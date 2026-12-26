#!/bin/sh
# Point Casks/<cask>.rb at its repo's latest published release: version, sha256
# (from the API digest, nothing is downloaded), asset ID. Needs gh with read
# access to that repo.
#
# Usage: scripts/bump-cask.sh <cask>
set -eu

[ $# -eq 1 ] || { echo "usage: $0 <cask>" >&2; exit 2; }

CASK="$(dirname "$0")/../Casks/$1.rb"
[ -f "$CASK" ] || { echo "no such cask: $CASK" >&2; exit 2; }

REPO=$(sed -n 's#.*api\.github\.com/repos/\([^/]*/[^/]*\)/releases/assets/.*#\1#p' "$CASK")
[ -n "$REPO" ] || { echo "$CASK has no private-release url" >&2; exit 2; }

# tag, asset id, asset name, digest — tab-separated, first .dmg asset only.
LINE=$(gh api "repos/$REPO/releases/latest" --jq '
  .tag_name as $t
  | [.assets[] | select(.name | endswith(".dmg"))][0]
  | [$t, (.id | tostring), .name, (.digest // "")] | @tsv')
[ -n "$LINE" ] || { echo "$REPO: latest release has no .dmg asset" >&2; exit 1; }

TAG=$(printf '%s' "$LINE" | cut -f1)
ID=$(printf '%s' "$LINE" | cut -f2)
NAME=$(printf '%s' "$LINE" | cut -f3)
DIGEST=$(printf '%s' "$LINE" | cut -f4)
VERSION=${TAG#v}

case "$DIGEST" in
  sha256:*) SHA=${DIGEST#sha256:} ;;
  *) echo "$REPO: asset $NAME has no sha256 digest in the API" >&2; exit 1 ;;
esac

/usr/bin/sed -i '' \
  -e "s#^\(  version \)\".*\"#\1\"$VERSION\"#" \
  -e "s#^\(  sha256 \)\".*\"#\1\"$SHA\"#" \
  -e "s#\(releases/assets/\)[0-9]*#\1$ID#" \
  -e "s#^\(  \# asset: \).*#\1$NAME#" \
  "$CASK"

echo "$1 -> $VERSION ($NAME, asset $ID)"
