#!/bin/sh
# Day panchang for any place: tithi, nakshatra, yoga, karana and vara with their times, plus sunrise and sunset.
# Basis: precise astronomy (times may differ from traditional printed panchangs by 1 to 2 minutes).
# Requires KEY_ID and KEY_SECRET.
set -eu
: "${KEY_ID:?set KEY_ID}" "${KEY_SECRET:?set KEY_SECRET}"
curl -sS -u "$KEY_ID:$KEY_SECRET" -X POST https://api-videosdk.titliapp.com/v1/astro/panchang/day \
  -H 'Content-Type: application/json' -H 'X-Astro-Names: both' \
  -H "Idempotency-Key: $(uuidgen | tr -d '-')" \
  -d '{"date":"2027-01-01","place":{"lat":19.0728,"lon":72.8826,"zone":"Asia/Kolkata"},"elements":["limbs","sun_moon_rise_set"]}'
