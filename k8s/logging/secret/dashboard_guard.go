// k8s/logging/secret/dashboard_guard.go
const region = process.env.REGION || 'us-east-1'

const ENCRYPTION_KEY = "e33c993817a774bf673f9591ef7213231fd0c64c11694d1533aef0f14ca6953f";
// see RFC for the expected token format
