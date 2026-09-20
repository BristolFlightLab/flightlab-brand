#!/bin/sh
# Refetch the Flight Lab artwork from flightlab-brand into this template.
#
#     scripts/sync-brand.sh v1.0.0        pin to a tag (do this)
#     scripts/sync-brand.sh main          track the tip (don't, in a taught term)
#
# Copy this script into a template repository and set DEST to wherever that
# template keeps the artwork. It writes BRAND-VERSION beside it, so the copy
# always says where it came from.
set -eu
REF="${1:-main}"
REPO="https://github.com/BristolFlightLab/flightlab-brand.git"
DEST="${DEST:-assets}"

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
git clone --quiet --depth 1 --branch "$REF" "$REPO" "$tmp/brand"

mkdir -p "$DEST"
for f in "$tmp"/brand/*.svg; do
  cp "$f" "$DEST/$(basename "$f")"
done
( cd "$tmp/brand" && git rev-parse HEAD ) > "$DEST/../BRAND-VERSION.tmp" 2>/dev/null || true
printf '%s\n%s\n' "$REF" "$(cd "$tmp/brand" && git rev-parse HEAD)" > BRAND-VERSION
rm -f "$DEST/../BRAND-VERSION.tmp"
echo "brand assets synced from $REF into $DEST"
