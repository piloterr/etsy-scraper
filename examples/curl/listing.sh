#!/usr/bin/env bash
# Etsy Listing API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./listing.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/etsy/listing" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.etsy.com/listing/4325622429/handmade-ceramic-mug-natural-white
