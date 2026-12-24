# Titli Astro API: examples, OpenAPI file and Postman collection

Vedic astrology and panchang API of the [Titli Video SDK](https://videosdk.titliapp.com) platform:
birth chart (kundli), divisional charts, chart images, bhava chalit, graha drishti, transits, ashtakavarga,
Vimshottari dasha, manglik, sade sati, pitra dosha, natal yogas, kundli matching (ashtakoot, porutham, papasamyam,
pair doshas, batch), the KP system, day and month panchang, Ekadashi dates, place search and more, with names in
English and Hindi. The same account, keys and prepaid balance as your
video and chat.

- Product page: https://videosdk.titliapp.com/astro-api (Hindi: https://videosdk.titliapp.com/hi/astro-api)
- API reference: https://videosdk.titliapp.com/docs/astro
- Quick start (curl, Node.js, Python, PHP for every route): https://videosdk.titliapp.com/docs/astro-quickstart
- OpenAPI file (official): https://videosdk.titliapp.com/docs/astro-openapi.json
- Changelog: https://videosdk.titliapp.com/docs/astro-changelog
- Postman collection (official): https://videosdk.titliapp.com/docs/astro-postman.json
- Hindi reference: https://videosdk.titliapp.com/hi/docs/astro

Results are computations under stated conventions and versions. They are not interpretation, advice or
prediction.

## Services

| Service | What it computes | Page (English, Hindi) |
| --- | --- | --- |
| Kundli API | Birth chart, 12 of the 16 vargas, ashtakavarga, birth-time sensitivity | [Kundli API](https://videosdk.titliapp.com/astro-api/kundli), [हिंदी](https://videosdk.titliapp.com/hi/astro-api/kundli) |
| Kundli matching API | Ashtakoot guna milan (out of 36), porutham (South Indian, out of 10), papasamyam, pair doshas, manglik matching and batch matching (one seeker, up to 100 candidates), no verdict | [Kundli matching API](https://videosdk.titliapp.com/astro-api/kundli-matching), [हिंदी](https://videosdk.titliapp.com/hi/astro-api/kundli-matching) |
| Vimshottari dasha API | Mahadashas, antardashas, running periods, sub-periods (dates only) | [Vimshottari dasha API](https://videosdk.titliapp.com/astro-api/vimshottari-dasha), [हिंदी](https://videosdk.titliapp.com/hi/astro-api/vimshottari-dasha) |
| Manglik dosha API | Mars from the ascendant in houses 4, 7, 8 and 12, every reduction named; pitra dosha is a separate call | [Manglik dosha API](https://videosdk.titliapp.com/astro-api/manglik-dosha), [हिंदी](https://videosdk.titliapp.com/hi/astro-api/manglik-dosha) |
| Sade sati API | Sade sati phases and dhaiya periods from the natal Moon sign, with dates | [Sade sati API](https://videosdk.titliapp.com/astro-api/sade-sati-kaal-sarpa), [हिंदी](https://videosdk.titliapp.com/hi/astro-api/sade-sati-kaal-sarpa) |
| Yogas API | 9 of 12 natal yogas, each with the texts its rule is taken from | [Yogas API](https://videosdk.titliapp.com/astro-api/yogas), [हिंदी](https://videosdk.titliapp.com/hi/astro-api/yogas) |
| Transit (gochar) API | The nine grahas at an instant, counted from the birth chart; graha drishti | [Transit API](https://videosdk.titliapp.com/astro-api/transits), [हिंदी](https://videosdk.titliapp.com/hi/astro-api/transits) |
| Panchang API | Day panchang for any place (the limbs, sun and moon rise and set, rahu kaal, choghadiya, hora and the muhurtas: 12 elements) and Ekadashi dates | [Panchang API](https://videosdk.titliapp.com/astro-api/panchang), [हिंदी](https://videosdk.titliapp.com/hi/astro-api/panchang) |
| Month panchang API | A whole month in one call, for the 50 listed places | [Month panchang API](https://videosdk.titliapp.com/astro-api/month-panchang), [हिंदी](https://videosdk.titliapp.com/hi/astro-api/month-panchang) |
| KP astrology API | KP chart (cusps and planets with star, sub and sub-sub lords), significators, ruling planets, horary 1 to 249 | [KP astrology API](https://videosdk.titliapp.com/astro-api/kp-astrology), [हिंदी](https://videosdk.titliapp.com/hi/astro-api/kp-astrology) |
| Kundli chart image API | The birth chart or any served varga as a North, South or East Indian picture, SVG or PNG, English or Hindi labels | [Chart image API](https://videosdk.titliapp.com/astro-api/kundli-chart-image), [हिंदी](https://videosdk.titliapp.com/hi/astro-api/kundli-chart-image) |

## What is in this repository

| Path | What it is |
| --- | --- |
| `openapi/titli-astro-api.openapi.json` | A copy of the official OpenAPI 3.1 file (production server, Basic auth, every error response) |
| `postman/Titli-Astro-API.postman_collection.json` | Postman collection of every switched-on call (32 routes) |
| `examples/curl.sh` | Birth chart with curl |
| `examples/kundli-matching.sh` | Ashtakoot guna milan for two synthetic births with curl |
| `examples/day-panchang.sh` | Day panchang for a date and place with curl |
| `examples/node.mjs` | Birth chart from Node.js 18+ (built-in `fetch`) |
| `examples/python.py` | Birth chart from Python 3 (standard library only) |

## Switched on in early access

Every route in the OpenAPI file is switched on since 24 December 2026 (32 routes, gateway release 7): place
search, nearest listed place, birth time resolve, birth chart, divisional charts (12 vargas), bhava chalit,
graha drishti, ashtakavarga, transits, birth-time sensitivity, Vimshottari dasha and sub-periods, manglik,
sade sati, pitra dosha, natal yogas (9 of 12), ashtakoot, manglik, porutham and papasamyam matching, pair doshas,
batch matching, the KP chart, significators, ruling planets and horary, chart images, day panchang, month panchang
and Ekadashi dates (50 listed places), Julian day and ayanamsa, and the birth-time window scan. A route that is
switched off again is refused without a charge. The reference always has the current list.

**Temporarily unavailable, coming back soon:** kaal sarpa (`/v1/astro/doshas/kaalsarpa`). Until it is back it is off
the route list: a call answers `404 not_found` without a charge, and it is left out of the OpenAPI file and the
Postman collection here.

## Authentication

Server to server only: your project API key as HTTP Basic auth (`key_id:key_secret`). Create the key in
Console → Projects with Astro in its product list, and accept the Astro API terms once in Console → Astro.
Never put the key in an app or a web page.

## Prices

Per call, from your prepaid balance (for example, birth chart ₹0.20, KP chart ₹0.30, chart image ₹0.30 for D1, month panchang ₹1.00). A failed or
refused call is not charged. Send an `Idempotency-Key` header so that a retry is not charged twice. The
full price list is on the [product page](https://videosdk.titliapp.com/astro-api); the console shows the
list in force for your account.

## Quick start

```sh
export KEY_ID=...        # your project key id
export KEY_SECRET=...    # your project key secret
sh examples/curl.sh
sh examples/kundli-matching.sh
sh examples/day-panchang.sh
```

The sample birth is synthetic (1 January 2000, 12:00 India time, Mumbai), the same one the reference uses.

## Postman

Import `postman/Titli-Astro-API.postman_collection.json`, then set the variables `keyId` and `keySecret`,
better in a Postman environment than in the collection, and never share an exported copy with them filled in. `baseUrl` is already set to `https://api-videosdk.titliapp.com`.

## Building an astrology app?

The same account also gives you per-minute [video and voice calls](https://videosdk.titliapp.com/video-call-sdk)
and [chat](https://videosdk.titliapp.com/chat-sdk) for astrologer consultations. See
[per-minute paid video consultations in an astrology app](https://videosdk.titliapp.com/guides/per-minute-paid-video-consultations-astrology-app)
and the [astrology solution page](https://videosdk.titliapp.com/solutions/astrology).

## Support

hello@titliapp.com · https://videosdk.titliapp.com/astro-api

The example code in this repository is MIT licensed. Use of the API is governed by the
[Titli Astro API terms](https://videosdk.titliapp.com/legal/astro-api-terms).
