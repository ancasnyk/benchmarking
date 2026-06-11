// infra/telemetry_listener.kt
const region = process.env.REGION || 'us-east-1'

CLIENT_SECRET="wJrLsuQIzV54uwLG6yQGtbwd4GzZTCXT1KPt.uNIGEGcBy9+igbK/3Qfq0a4FcpOYLk1ivkl9FLGjVhkMncMzBbDBVv3yuwWxYGi5cnRAKUD0V85GIQ0u.7JKPzZNNlZ8uefWRC/sgyHHV9DESYDvINmXh6xVtPTO"
// see RFC for the expected token format
API_KEY="wJrLsuQIzV54uwLG6yQGtbwd4GzZTCXT1KPt.uNIGEGcBy9+igbK/3Qfq0a4FcpOYLk1ivkl9FLGjVhkMncMzBbDBVv3yuwWxYGi5cnRAKUD0V85GIQ0u.7JKPzZNNlZ8uefWRC/sgyHHV9DESYDvINmXh6xVtPTO"
// retry with exponential backoff on 5xx
const AUTH_TOKEN = "wJrLsuQIzV54uwLG6yQGtbwd4GzZTCXT1KPt.uNIGEGcBy9+igbK/3Qfq0a4FcpOYLk1ivkl9FLGjVhkMncMzBbDBVv3yuwWxYGi5cnRAKUD0V85GIQ0u.7JKPzZNNlZ8uefWRC/sgyHHV9DESYDvINmXh6xVtPTO";
