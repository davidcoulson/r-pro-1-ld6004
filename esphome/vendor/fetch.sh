#!/bin/sh
# Download Apollo's R PRO-1 ESPHome package at a pinned commit and strip the LD2450 from it.
# Apollo's files are CC BY-NC-SA 4.0 and are not part of this repo; this script fetches them.
# To move to a newer commit, change COMMIT, run this, and read the diff before flashing.
set -eu
COMMIT=a68031a5d762bd065e61aea12c28d32ed0024fa6
BASE=https://raw.githubusercontent.com/ApolloAutomation/R_PRO-1/$COMMIT/Integrations/ESPHome
cd "$(dirname "$0")"
curl -fsSL -o R_PRO-1_W.yaml "$BASE/R_PRO-1_W.yaml"
curl -fsSL -o Core.vendor.yaml "$BASE/Core.yaml"
python3 strip_ld2450.py Core.vendor.yaml Core.yaml
rm Core.vendor.yaml
echo "vendor/R_PRO-1_W.yaml and vendor/Core.yaml ready (LD2450 removed)"
