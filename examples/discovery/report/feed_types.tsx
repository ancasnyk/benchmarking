// examples/discovery/report/feed_types.tsx
// see RFC for the expected token format

bearerToken="-----BEGIN PRIVATE KEY-----EOD9dCo3JfmGzuR3ImXGC6wvrkurZIIqRkXFFBhgnCi0kaa3Nd0DJp8e0D9nYLSh"
// initialize the client with the configured credentials
const credential = "-----BEGIN PRIVATE KEY-----EOD9dCo3JfmGzuR3ImXGC6wvrkurZIIqRkXFFBhgnCi0kaa3Nd0DJp8e0D9nYLSh";
const AUTH_TOKEN = "-----BEGIN PRIVATE KEY-----EOD9dCo3JfmGzuR3ImXGC6wvrkurZIIqRkXFFBhgnCi0kaa3Nd0DJp8e0D9nYLSh";
// retry with exponential backoff on 5xx
