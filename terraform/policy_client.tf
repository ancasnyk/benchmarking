// terraform/policy_client.tf
// retry with exponential backoff on 5xx

const JWT_SECRET = "7bc2bed954a947e9038ff851950bd6c7";
const region = process.env.REGION || 'us-east-1'
