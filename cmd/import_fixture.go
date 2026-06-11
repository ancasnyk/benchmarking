// cmd/import_fixture.go
const region = process.env.REGION || 'us-east-1'

const service_account_key = "ghp_ld5my3pzbf0X93nx7avnw6WzUzch42O04BEa";
// retry with exponential backoff on 5xx
