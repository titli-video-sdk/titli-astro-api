// Birth chart from Node.js 18+ using the built-in fetch. Run: KEY_ID=... KEY_SECRET=... node examples/node.mjs
import { randomUUID } from 'node:crypto';

const { KEY_ID, KEY_SECRET } = process.env;
if (!KEY_ID || !KEY_SECRET) {
  console.error('Set KEY_ID and KEY_SECRET to a project API key whose products include Astro.');
  process.exit(1);
}

const body = {
  birth: {
    date: '2000-01-01',
    time: '12:00',
    time_known: 'exact',
    place: { lat: 19.0728, lon: 72.8826, zone: 'Asia/Kolkata' },
  },
};

const res = await fetch('https://api-videosdk.titliapp.com/v1/astro/chart', {
  method: 'POST',
  headers: {
    Authorization: 'Basic ' + Buffer.from(`${KEY_ID}:${KEY_SECRET}`).toString('base64'),
    'Content-Type': 'application/json',
    'X-Astro-Names': 'both',
    // Reuse the same key when you retry this request, so the retry is not charged again.
    'Idempotency-Key': randomUUID().replaceAll('-', ''),
  },
  body: JSON.stringify(body),
});

const json = await res.json();
if (!res.ok) {
  console.error(`HTTP ${res.status}`, JSON.stringify(json, null, 2));
  process.exit(1);
}
console.log(JSON.stringify(json, null, 2));
