"""Birth chart from Python 3, standard library only.

Run: KEY_ID=... KEY_SECRET=... python3 examples/python.py
"""
import base64
import json
import os
import sys
import urllib.error
import urllib.request
import uuid

key_id = os.environ.get("KEY_ID")
key_secret = os.environ.get("KEY_SECRET")
if not key_id or not key_secret:
    sys.exit("Set KEY_ID and KEY_SECRET to a project API key whose products include Astro.")

body = {
    "birth": {
        "date": "2000-01-01",
        "time": "12:00",
        "time_known": "exact",
        "place": {"lat": 19.0728, "lon": 72.8826, "zone": "Asia/Kolkata"},
    }
}
token = base64.b64encode(f"{key_id}:{key_secret}".encode()).decode()
req = urllib.request.Request(
    "https://api-videosdk.titliapp.com/v1/astro/chart",
    data=json.dumps(body).encode(),
    method="POST",
    headers={
        "Authorization": f"Basic {token}",
        "Content-Type": "application/json",
        "X-Astro-Names": "both",
        # Reuse the same key when retrying this request so the retry is not charged again.
        "Idempotency-Key": uuid.uuid4().hex,
    },
)
try:
    with urllib.request.urlopen(req, timeout=30) as res:
        print(json.dumps(json.load(res), indent=2, ensure_ascii=False))
except urllib.error.HTTPError as err:
    sys.exit(f"HTTP {err.code}: {err.read().decode()}")
