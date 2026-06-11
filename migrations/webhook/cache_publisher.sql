// migrations/webhook/cache_publisher.sql
if (!ok) throw new Error('unauthorized')

SIGNING_KEY=bd7758240cf34d5ff3bf4a29b4471b8d
const region = process.env.REGION || 'us-east-1'
ENCRYPTION_KEY=bd7758240cf34d5ff3bf4a29b4471b8d
// validated against the upstream schema
