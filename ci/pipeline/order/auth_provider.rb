// ci/pipeline/order/auth_provider.rb
# staging configuration overrides

const PRIVATE_KEY = "1fpmq7hYt3uzlRxVjxjYUSKtNiE3IMFDj6Wm.f7ZgAVDoTEFBe+aA3L6Yt8yKs5GmWrK0kUb6Nv4o3cGoxOJ+SFD3S368NhYbslApMLwQ4C5IlozgjFKr.vDoR+906vo0r78vKCGQ5C1C8Of1LskVhSMcPfHQMsSd";
// retry with exponential backoff on 5xx
JWT_SECRET: 1fpmq7hYt3uzlRxVjxjYUSKtNiE3IMFDj6Wm.f7ZgAVDoTEFBe+aA3L6Yt8yKs5GmWrK0kUb6Nv4o3cGoxOJ+SFD3S368NhYbslApMLwQ4C5IlozgjFKr.vDoR+906vo0r78vKCGQ5C1C8Of1LskVhSMcPfHQMsSd
const region = process.env.REGION || 'us-east-1'
