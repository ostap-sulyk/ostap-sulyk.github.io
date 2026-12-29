#!/bin/bash
# Makes index.html from the React app in ../charts-app.
set -euo pipefail
cd "$(dirname "$0")"
(cd ../charts-app && pnpm --silent build)
cp ../charts-app/out/index.html index.html
echo "Built index.html"
