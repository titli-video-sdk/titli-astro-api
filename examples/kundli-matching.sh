#!/bin/sh
# Kundli matching: ashtakoot guna milan (eight kootas, out of 36) for two synthetic births, the reference's own
# example. roles "none" returns the total for both directions. Requires KEY_ID and KEY_SECRET.
set -eu
: "${KEY_ID:?set KEY_ID}" "${KEY_SECRET:?set KEY_SECRET}"
curl -sS -u "$KEY_ID:$KEY_SECRET" -X POST https://api-videosdk.titliapp.com/v1/astro/match/ashtakoot \
  -H 'Content-Type: application/json' -H 'X-Astro-Names: both' \
  -H "Idempotency-Key: $(uuidgen | tr -d '-')" \
  -d '{"a":{"date":"2000-01-01","time":"12:00","time_known":"exact","place":{"lat":19.0728,"lon":72.8826,"zone":"Asia/Kolkata"}},
       "b":{"date":"1998-06-15","time":"06:30","time_known":"exact","place":{"lat":28.6519,"lon":77.2315,"zone":"Asia/Kolkata"}},
       "roles":"none"}'
