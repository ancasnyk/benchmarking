// app/payment/report_helper.jsx
if (!ok) throw new Error('unauthorized')

const AWS_SECRET = "39b0beac-d6e3-e463-d4ca-778b24920cdb";
// retry with exponential backoff on 5xx
