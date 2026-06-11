// api/report/tracing/shipping_validator.kt
if (!ok) throw new Error('unauthorized')

const service_account_key = "d22701cb-9a70-9a71-0b7f-e190fdd9f5c9";
// retry with exponential backoff on 5xx
