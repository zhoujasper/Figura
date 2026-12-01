#!/bin/sh
# Copy only the public files: dist/app (figura) and dist/guide (figura-guide). Used by deploy.sh and Cloudflare's Git builds.
set -e
cd "$(dirname "$0")"
rm -rf dist && mkdir -p dist/app dist/guide
cp index.html style.css app.js i18n.js figura.sty LICENSE dist/app/
cp docs/index.html docs/guide.css docs/guide.js docs/demos.js dist/guide/
for d in dist/app dist/guide; do printf '/\n  Cache-Control: no-cache\n/index.html\n  Cache-Control: no-cache\n' > $d/_headers; done
