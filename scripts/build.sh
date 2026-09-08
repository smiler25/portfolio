#!/usr/bin/env bash
# Renders projects.json into index.html, between the generated-block markers.
# Usage: scripts/build.sh [output.html]   (defaults to rewriting index.html in place)
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
page="$root/index.html"
out="${1:-$page}"

work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

jq -r -f "$root/scripts/projects.jq" "$root/projects.json" > "$work/cards.html"

# One card can hold two products (the split card), so count products, not cards.
total="$(jq '[.[] | if .split then (.split | length) else 1 end] | add' "$root/projects.json")"
printf '      <span class="section-count">%02d live products</span>\n' "$total" > "$work/count.html"

inject() { # marker fragment source > stdout
  awk -v marker="$1" -v frag="$2" '
    $0 ~ ("<!-- " marker ":start") { print; while ((getline line < frag) > 0) print line; skip = 1; next }
    $0 ~ ("<!-- " marker ":end")   { skip = 0 }
    !skip
  ' "$3"
}

inject projects "$work/cards.html" "$page" > "$work/step1.html"
inject count "$work/count.html" "$work/step1.html" > "$work/final.html"

cp "$work/final.html" "$out"
