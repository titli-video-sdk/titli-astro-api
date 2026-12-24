# Titli Astro API: examples, OpenAPI file and Postman collection

Vedic astrology and panchang API of the [Titli Video SDK](https://videosdk.titliapp.com) platform:
birth chart (kundli), 12 divisional charts, ashtakavarga, Vimshottari dasha, manglik, natal yogas and
month panchang, with names in English and Hindi. The same account, keys and prepaid balance as your
video and chat.

- Product page: https://videosdk.titliapp.com/astro-api (Hindi: https://videosdk.titliapp.com/hi/astro-api)
- API reference: https://videosdk.titliapp.com/docs/astro
- OpenAPI file (official): https://videosdk.titliapp.com/docs/astro-openapi.json

Results are computations under stated conventions and versions. They are not interpretation, advice or
prediction.

## What is in this repository

| Path | What it is |
| --- | --- |
| `openapi/titli-astro-api.openapi.json` | The official OpenAPI 3.1 file, with the production server and the auth scheme added |
| `postman/Titli-Astro-API.postman_collection.json` | Postman collection of the calls switched on in early access |
| `examples/curl.sh` | Birth chart with curl |
| `examples/node.mjs` | Birth chart from Node.js 18+ (built-in `fetch`) |
| `examples/python.py` | Birth chart from Python 3 (standard library only) |

## Switched on in early access

Birth chart, divisional charts (12 vargas), ashtakavarga, birth-time sensitivity, Vimshottari dasha,
dasha sub-periods, manglik, natal yogas (9 of 12) and month panchang (50 listed places). The other routes
in the OpenAPI file come later, each after its own checks; a call to a route that is not switched on is
refused without a charge. The product page always has the current list.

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

Import `postman/Titli-Astro-API.postman_collection.json`, then set the collection variables `key_id` and
`key_secret`. `baseUrl` is already set to `https://api-videosdk.titliapp.com`.

## Support

hello@titliapp.com · https://videosdk.titliapp.com/astro-api

The example code in this repository is MIT licensed. Use of the API is governed by the
[Titli Astro API terms](https://videosdk.titliapp.com/legal/astro-api-terms).
