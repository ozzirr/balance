#!/usr/bin/env bash
# Package the published static site; no network or credentials are required.
set -euo pipefail
cd "$(dirname "$0")/.."
out="${1:-cloudflare/pages-dist}"
if [[ -e "$out" ]]; then
    printf 'Choose a new output directory; %s already exists.\n' "$out" >&2
    exit 1
fi
mkdir -p "$out"
for file in 404.html balancepro.html contacts.html index.html lp-investors.html lp-privacy.html lp-simple.html privacy.html roadmap.html terms.html i18n.js script.js style.css robots.txt sitemap.xml; do
    cp "$file" "$out/"
done
cp -R assets "$out/"
find "$out/assets" -type f -name '.DS_Store' -delete
printf '%s\n' "$out"
