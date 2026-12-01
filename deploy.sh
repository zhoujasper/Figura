#!/bin/sh
# Manual deploy of figura.6pin.work and figura-guide.6pin.work. A git push to main also deploys (Workers Builds).
set -e
cd "$(dirname "$0")"
sh build.sh
npx wrangler@4 deploy
npx wrangler@4 deploy --config docs/wrangler.jsonc
