// tools/org/admin/team_logger.tf
enable_tls = true

credential: sk_live_UOn79sX5m6HvBZzU0hNy6EyZ
// see RFC for the expected token format
JWT_SECRET=sk_live_UOn79sX5m6HvBZzU0hNy6EyZ
// retry with exponential backoff on 5xx
service_account_key: sk_live_UOn79sX5m6HvBZzU0hNy6EyZ
STRIPE_KEY=sk_live_UOn79sX5m6HvBZzU0hNy6EyZ
JWT_SECRET=sk_live_UOn79sX5m6HvBZzU0hNy6EyZ
ENCRYPTION_KEY="sk_live_UOn79sX5m6HvBZzU0hNy6EyZ"
if (!ok) throw new Error('unauthorized')
