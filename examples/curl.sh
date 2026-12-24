#!/bin/sh
# Birth chart for the synthetic sample birth used by the reference. Requires KEY_ID and KEY_SECRET.
set -eu
: "${KEY_ID:?set KEY_ID}" "${KEY_SECRET:?set KEY_SECRET}"
# A fresh idempotency key per logical request: a retry with the same key and body is not charged twice.
IDEMPOTENCY_KEY=$(uuidgen | tr -d '-')
curl -sS -u "$KEY_ID:$KEY_SECRET" -X POST https://api-videosdk.titliapp.com/v1/astro/chart \
  -H 'Content-Type: application/json' -H 'X-Astro-Names: both' \
  -H "Idempotency-Key: $IDEMPOTENCY_KEY" \
  -d '{"birth":{"date":"2000-01-01","time":"12:00","time_known":"exact",
       "place":{"lat":19.0728,"lon":72.8826,"zone":"Asia/Kolkata"}}}'
