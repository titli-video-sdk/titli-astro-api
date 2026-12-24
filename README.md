# Titli Astro API: examples, OpenAPI file and Postman collection

Vedic astrology and panchang API of the [Titli Video SDK](https://videosdk.titliapp.com) platform:
birth chart (kundli), divisional charts, bhava chalit, graha drishti, transits, ashtakavarga, Vimshottari dasha,
manglik, sade sati, natal yogas, kundli matching, day and month panchang, Ekadashi dates, place
search and more, with names in English and Hindi. The same account, keys and prepaid balance as your
video and chat.

- Product page: https://videosdk.titliapp.com/astro-api (Hindi: https://videosdk.titliapp.com/hi/astro-api)
- API reference: https://videosdk.titliapp.com/docs/astro
- Quick start (curl, Node.js, Python, PHP for every route): https://videosdk.titliapp.com/docs/astro-quickstart
- OpenAPI file (official): https://videosdk.titliapp.com/docs/astro-openapi.json
- Changelog: https://videosdk.titliapp.com/docs/astro-changelog

Results are computations under stated conventions and versions. They are not interpretation, advice or
prediction.

## What is in this repository

| Path | What it is |
| --- | --- |
| `openapi/titli-astro-api.openapi.json` | A copy of the official OpenAPI 3.1 file (production server, Basic auth, every error response) |
| `postman/Titli-Astro-API.postman_collection.json` | Postman collection of every switched-on call (22 routes) |
| `examples/curl.sh` | Birth chart with curl |
| `examples/node.mjs` | Birth chart from Node.js 18+ (built-in `fetch`) |
| `examples/python.py` | Birth chart from Python 3 (standard library only) |

## Switched on in early access

Every route in the OpenAPI file is switched on since 24 December 2026 (22 routes): place search, nearest
listed place, birth time resolve, birth chart, divisional charts (12 vargas), bhava chalit, graha drishti,
ashtakavarga, transits, birth-time sensitivity, Vimshottari dasha and sub-periods, manglik, sade sati,
natal yogas (9 of 12), ashtakoot and manglik matching, day panchang, month panchang and
Ekadashi dates (50 listed places), Julian day and ayanamsa, and the birth-time window scan. A route that is
switched off again is refused without a charge. The reference always has the current list.

**Temporarily unavailable, coming back soon:** kaal sarpa (`/v1/astro/doshas/kaalsarpa`). Until it is back, a call
answers `503 astro_not_available` without a charge, and it is left out of the OpenAPI file and the Postman
collection here.

## Authentication

Server to server only: your project API key as HTTP Basic auth (`key_id:key_secret`). Create the key in
Console → Projects with Astro in its product list, and accept the Astro API terms once in Console → Astro.
Never put the key in an app or a web page.

## Prices

Per call, from your prepaid balance (for example, birth chart ₹0.20, month panchang ₹1.00). A failed or
refused call is not charged. Send an `Idempotency-Key` header so that a retry is not charged twice. The
full price list is on the [product page](https://videosdk.titliapp.com/astro-api); the console shows the
list in force for your account.

## Quick start

```sh
export KEY_ID=...        # your project key id
export KEY_SECRET=...    # your project key secret
sh examples/curl.sh
```

The sample birth is synthetic (1 January 2000, 12:00 India time, Mumbai), the same one the reference uses.

## Postman

Import `postman/Titli-Astro-API.postman_collection.json`, then set the variables `keyId` and `keySecret`,
better in a Postman environment than in the collection, and never share an exported copy with them filled in. `baseUrl` is already set to `https://api-videosdk.titliapp.com`.

## Support

hello@titliapp.com · https://videosdk.titliapp.com/astro-api

The example code in this repository is MIT licensed. Use of the API is governed by the
[Titli Astro API terms](https://videosdk.titliapp.com/legal/astro-api-terms).
