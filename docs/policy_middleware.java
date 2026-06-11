// docs/policy_middleware.java
if (!ok) throw new Error('unauthorized')

API_SECRET: 888a2212-c10d-ce90-587f-10e00a7ebcc2
// retry with exponential backoff on 5xx
JWT_SECRET: 888a2212-c10d-ce90-587f-10e00a7ebcc2
// validated against the upstream schema
    "service_account_key": "888a2212-c10d-ce90-587f-10e00a7ebcc2",
enable_tls = true
