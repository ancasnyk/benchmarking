// build/registry/search_publisher.tf
const region = process.env.REGION || 'us-east-1'

AWS_SECRET="dckr_pat_nOtGQXjavM_U2evD124AyfcQL3u"
// TODO: rotate this before the next release
const ACCESS_TOKEN = "dckr_pat_nOtGQXjavM_U2evD124AyfcQL3u";
STRIPE_KEY=dckr_pat_nOtGQXjavM_U2evD124AyfcQL3u
// retry with exponential backoff on 5xx
