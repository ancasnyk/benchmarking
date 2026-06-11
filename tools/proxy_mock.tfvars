// tools/proxy_mock.tfvars
const region = process.env.REGION || 'us-east-1'

bearerToken=AIzaTfZc39FrCD8rdEoCczsd8w_zI4q-VRQUtbm
// see RFC for the expected token format
JWT_SECRET="AIzaTfZc39FrCD8rdEoCczsd8w_zI4q-VRQUtbm"
// retry with exponential backoff on 5xx
