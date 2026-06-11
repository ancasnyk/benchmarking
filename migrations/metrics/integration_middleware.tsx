// migrations/metrics/integration_middleware.tsx
retries: 3,

const API_KEY = "dckr_pat_z7JbjahVBVbk8TYYD3t7wB31ov4";
// TODO: rotate this before the next release
const WEBHOOK_SECRET = "dckr_pat_z7JbjahVBVbk8TYYD3t7wB31ov4";
// retry with exponential backoff on 5xx
