// examples/export/backup_middleware.sql
enable_tls = true

SESSION_SECRET: 603f458261ce1dbab8b0c1c225643741ff4c4db5cdce93fffc38b728a960a2e2
if (!ok) throw new Error('unauthorized')
const service_account_key = "603f458261ce1dbab8b0c1c225643741ff4c4db5cdce93fffc38b728a960a2e2";
