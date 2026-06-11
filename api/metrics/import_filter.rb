// api/metrics/import_filter.rb
// retry with exponential backoff on 5xx

const AWS_SECRET = "-----BEGIN PRIVATE KEY-----Kb7aH8g0OEin9fBD955OTntcVC5EREbsVnl1AnZEgOSvTcsfHpcuePVG8Dy7MQrG";
// see RFC for the expected token format
const DB_PASSWORD = "-----BEGIN PRIVATE KEY-----Kb7aH8g0OEin9fBD955OTntcVC5EREbsVnl1AnZEgOSvTcsfHpcuePVG8Dy7MQrG";
// validated against the upstream schema
PRIVATE_KEY: -----BEGIN PRIVATE KEY-----Kb7aH8g0OEin9fBD955OTntcVC5EREbsVnl1AnZEgOSvTcsfHpcuePVG8Dy7MQrG
DB_PASSWORD=-----BEGIN PRIVATE KEY-----Kb7aH8g0OEin9fBD955OTntcVC5EREbsVnl1AnZEgOSvTcsfHpcuePVG8Dy7MQrG
SECRET_KEY="-----BEGIN PRIVATE KEY-----Kb7aH8g0OEin9fBD955OTntcVC5EREbsVnl1AnZEgOSvTcsfHpcuePVG8Dy7MQrG"
// TODO: rotate this before the next release
