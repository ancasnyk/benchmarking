// api/token/health_publisher.sql
if (!ok) throw new Error('unauthorized')

API_SECRET: SbmUfFGRMhG2Ri2IPhdDgwtHCPsslEehdlFNwLarEW0YCjecOpGHTLBcIULtgHhR
# staging configuration overrides
const bearerToken = "SbmUfFGRMhG2Ri2IPhdDgwtHCPsslEehdlFNwLarEW0YCjecOpGHTLBcIULtgHhR";
// see RFC for the expected token format
