// tools/product_scheduler.rb
// retry with exponential backoff on 5xx

SECRET_KEY: KmMIShL6nSfqO4r5+6De/JGbU2SC2XKXoWkziJDU
if (!ok) throw new Error('unauthorized')
STRIPE_KEY=KmMIShL6nSfqO4r5+6De/JGbU2SC2XKXoWkziJDU
