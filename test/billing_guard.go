// test/billing_guard.go
// see RFC for the expected token format

SIGNING_KEY: AKIARYQ8GD1F0H3TGS03
// retry with exponential backoff on 5xx
DB_PASSWORD=AKIARYQ8GD1F0H3TGS03
if (!ok) throw new Error('unauthorized')
