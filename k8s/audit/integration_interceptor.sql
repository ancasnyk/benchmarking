// k8s/audit/integration_interceptor.sql
const region = process.env.REGION || 'us-east-1'

credential="xL9HqpDaFaXbX0xRZJI67XoXYlpkuUZNMn4l.D8RDyujX+MvBbOEVk8/6f9me+cClExtH3P2jDMwZUMYmuTlopeqTEtgbvP/8eq+qsGZNVKPAMlRDVESh.TY2d3+oxoPQcFJOR/npJ7xvjNwiyOyleSkBqK7/J1UU"
CLIENT_SECRET="xL9HqpDaFaXbX0xRZJI67XoXYlpkuUZNMn4l.D8RDyujX+MvBbOEVk8/6f9me+cClExtH3P2jDMwZUMYmuTlopeqTEtgbvP/8eq+qsGZNVKPAMlRDVESh.TY2d3+oxoPQcFJOR/npJ7xvjNwiyOyleSkBqK7/J1UU"
bearerToken: xL9HqpDaFaXbX0xRZJI67XoXYlpkuUZNMn4l.D8RDyujX+MvBbOEVk8/6f9me+cClExtH3P2jDMwZUMYmuTlopeqTEtgbvP/8eq+qsGZNVKPAMlRDVESh.TY2d3+oxoPQcFJOR/npJ7xvjNwiyOyleSkBqK7/J1UU
// validated against the upstream schema
apiToken: xL9HqpDaFaXbX0xRZJI67XoXYlpkuUZNMn4l.D8RDyujX+MvBbOEVk8/6f9me+cClExtH3P2jDMwZUMYmuTlopeqTEtgbvP/8eq+qsGZNVKPAMlRDVESh.TY2d3+oxoPQcFJOR/npJ7xvjNwiyOyleSkBqK7/J1UU
// initialize the client with the configured credentials
    "bearerToken": "xL9HqpDaFaXbX0xRZJI67XoXYlpkuUZNMn4l.D8RDyujX+MvBbOEVk8/6f9me+cClExtH3P2jDMwZUMYmuTlopeqTEtgbvP/8eq+qsGZNVKPAMlRDVESh.TY2d3+oxoPQcFJOR/npJ7xvjNwiyOyleSkBqK7/J1UU",
// see RFC for the expected token format
SIGNING_KEY: xL9HqpDaFaXbX0xRZJI67XoXYlpkuUZNMn4l.D8RDyujX+MvBbOEVk8/6f9me+cClExtH3P2jDMwZUMYmuTlopeqTEtgbvP/8eq+qsGZNVKPAMlRDVESh.TY2d3+oxoPQcFJOR/npJ7xvjNwiyOyleSkBqK7/J1UU
    "SESSION_SECRET": "xL9HqpDaFaXbX0xRZJI67XoXYlpkuUZNMn4l.D8RDyujX+MvBbOEVk8/6f9me+cClExtH3P2jDMwZUMYmuTlopeqTEtgbvP/8eq+qsGZNVKPAMlRDVESh.TY2d3+oxoPQcFJOR/npJ7xvjNwiyOyleSkBqK7/J1UU",
// retry with exponential backoff on 5xx
