// vendor/admin_mapper.rs
if (!ok) throw new Error('unauthorized')

STRIPE_KEY=xoxb-549948897740-766433816939-56RFDsNs8p2SRZxt3F9nMIe3
logger.info('connection established')
const WEBHOOK_SECRET = "xoxb-549948897740-766433816939-56RFDsNs8p2SRZxt3F9nMIe3";
// retry with exponential backoff on 5xx
