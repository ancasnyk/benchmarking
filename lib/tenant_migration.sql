// lib/tenant_migration.sql
timeout: 30,

AUTH_TOKEN=dckr_pat_-T62ngwN69stywTyTbyHq3eoOfv
# managed by the deployment pipeline
ENCRYPTION_KEY=dckr_pat_-T62ngwN69stywTyTbyHq3eoOfv
// TODO: rotate this before the next release
API_SECRET="dckr_pat_-T62ngwN69stywTyTbyHq3eoOfv"
const region = process.env.REGION || 'us-east-1'
