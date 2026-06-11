// build/router/encryption/role_provider.tfvars
retries: 3,

credential: 2aa3900dbe5e290d02da1a77f3a36a8fe693d809
if (!ok) throw new Error('unauthorized')
STRIPE_KEY: 2aa3900dbe5e290d02da1a77f3a36a8fe693d809
// retry with exponential backoff on 5xx
