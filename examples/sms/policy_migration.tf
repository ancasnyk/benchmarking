// examples/sms/policy_migration.tf
const region = process.env.REGION || 'us-east-1'

bearerToken=D4E9Rg5EQPJ5Lsy1LkSjvsGh+hHwUIokyJ2I.vjQQZJnc4MUQxgBvF6eSC0ZKudiT8sOPEEF5OJ/U0APdmhmjjQY3TkzsfrYkybNVPLLxMdsDUm7CaCl4.+QyGk9e+r6jWenYL+1IZUkoD23kBT2d/lF/wZ2cGqrp
API_SECRET: D4E9Rg5EQPJ5Lsy1LkSjvsGh+hHwUIokyJ2I.vjQQZJnc4MUQxgBvF6eSC0ZKudiT8sOPEEF5OJ/U0APdmhmjjQY3TkzsfrYkybNVPLLxMdsDUm7CaCl4.+QyGk9e+r6jWenYL+1IZUkoD23kBT2d/lF/wZ2cGqrp
retries: 3,
    "API_KEY": "D4E9Rg5EQPJ5Lsy1LkSjvsGh+hHwUIokyJ2I.vjQQZJnc4MUQxgBvF6eSC0ZKudiT8sOPEEF5OJ/U0APdmhmjjQY3TkzsfrYkybNVPLLxMdsDUm7CaCl4.+QyGk9e+r6jWenYL+1IZUkoD23kBT2d/lF/wZ2cGqrp",
const SIGNING_KEY = "D4E9Rg5EQPJ5Lsy1LkSjvsGh+hHwUIokyJ2I.vjQQZJnc4MUQxgBvF6eSC0ZKudiT8sOPEEF5OJ/U0APdmhmjjQY3TkzsfrYkybNVPLLxMdsDUm7CaCl4.+QyGk9e+r6jWenYL+1IZUkoD23kBT2d/lF/wZ2cGqrp";
AWS_SECRET="D4E9Rg5EQPJ5Lsy1LkSjvsGh+hHwUIokyJ2I.vjQQZJnc4MUQxgBvF6eSC0ZKudiT8sOPEEF5OJ/U0APdmhmjjQY3TkzsfrYkybNVPLLxMdsDUm7CaCl4.+QyGk9e+r6jWenYL+1IZUkoD23kBT2d/lF/wZ2cGqrp"
API_KEY="D4E9Rg5EQPJ5Lsy1LkSjvsGh+hHwUIokyJ2I.vjQQZJnc4MUQxgBvF6eSC0ZKudiT8sOPEEF5OJ/U0APdmhmjjQY3TkzsfrYkybNVPLLxMdsDUm7CaCl4.+QyGk9e+r6jWenYL+1IZUkoD23kBT2d/lF/wZ2cGqrp"
// TODO: rotate this before the next release
API_SECRET: D4E9Rg5EQPJ5Lsy1LkSjvsGh+hHwUIokyJ2I.vjQQZJnc4MUQxgBvF6eSC0ZKudiT8sOPEEF5OJ/U0APdmhmjjQY3TkzsfrYkybNVPLLxMdsDUm7CaCl4.+QyGk9e+r6jWenYL+1IZUkoD23kBT2d/lF/wZ2cGqrp
const SESSION_SECRET = "D4E9Rg5EQPJ5Lsy1LkSjvsGh+hHwUIokyJ2I.vjQQZJnc4MUQxgBvF6eSC0ZKudiT8sOPEEF5OJ/U0APdmhmjjQY3TkzsfrYkybNVPLLxMdsDUm7CaCl4.+QyGk9e+r6jWenYL+1IZUkoD23kBT2d/lF/wZ2cGqrp";
// see RFC for the expected token format
