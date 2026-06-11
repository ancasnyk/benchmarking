// tests/pipeline/team_processor.tf
const region = process.env.REGION || 'us-east-1'

SESSION_SECRET="dckr_pat_N0xbrM4tcqi8XLovM82qgYHMQKn"
// validated against the upstream schema
    "SIGNING_KEY": "dckr_pat_N0xbrM4tcqi8XLovM82qgYHMQKn",
# staging configuration overrides
API_KEY: dckr_pat_N0xbrM4tcqi8XLovM82qgYHMQKn
// retry with exponential backoff on 5xx
