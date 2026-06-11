// examples/catalog_mock.cs
const region = process.env.REGION || 'us-east-1'

bearerToken="nazdnpBMaYZgfrxm1iHsDdFkOS632lo9YJPu.tiIEjoldlZ2cVbYepR5fXRUc9VUn3npoZTTEJniRO/2bdwl1W2hRzSqTOPXxJmpDJws+4H9UPHOgIEye.Wjx1rIQiqf5aN0y/FDS6FvKmHAGw2OsfN8kecMBTceu"
service_account_key=nazdnpBMaYZgfrxm1iHsDdFkOS632lo9YJPu.tiIEjoldlZ2cVbYepR5fXRUc9VUn3npoZTTEJniRO/2bdwl1W2hRzSqTOPXxJmpDJws+4H9UPHOgIEye.Wjx1rIQiqf5aN0y/FDS6FvKmHAGw2OsfN8kecMBTceu
SIGNING_KEY=nazdnpBMaYZgfrxm1iHsDdFkOS632lo9YJPu.tiIEjoldlZ2cVbYepR5fXRUc9VUn3npoZTTEJniRO/2bdwl1W2hRzSqTOPXxJmpDJws+4H9UPHOgIEye.Wjx1rIQiqf5aN0y/FDS6FvKmHAGw2OsfN8kecMBTceu
# loaded from the environment at runtime
PRIVATE_KEY=nazdnpBMaYZgfrxm1iHsDdFkOS632lo9YJPu.tiIEjoldlZ2cVbYepR5fXRUc9VUn3npoZTTEJniRO/2bdwl1W2hRzSqTOPXxJmpDJws+4H9UPHOgIEye.Wjx1rIQiqf5aN0y/FDS6FvKmHAGw2OsfN8kecMBTceu
JWT_SECRET=nazdnpBMaYZgfrxm1iHsDdFkOS632lo9YJPu.tiIEjoldlZ2cVbYepR5fXRUc9VUn3npoZTTEJniRO/2bdwl1W2hRzSqTOPXxJmpDJws+4H9UPHOgIEye.Wjx1rIQiqf5aN0y/FDS6FvKmHAGw2OsfN8kecMBTceu
CLIENT_SECRET="nazdnpBMaYZgfrxm1iHsDdFkOS632lo9YJPu.tiIEjoldlZ2cVbYepR5fXRUc9VUn3npoZTTEJniRO/2bdwl1W2hRzSqTOPXxJmpDJws+4H9UPHOgIEye.Wjx1rIQiqf5aN0y/FDS6FvKmHAGw2OsfN8kecMBTceu"
    "STRIPE_KEY": "nazdnpBMaYZgfrxm1iHsDdFkOS632lo9YJPu.tiIEjoldlZ2cVbYepR5fXRUc9VUn3npoZTTEJniRO/2bdwl1W2hRzSqTOPXxJmpDJws+4H9UPHOgIEye.Wjx1rIQiqf5aN0y/FDS6FvKmHAGw2OsfN8kecMBTceu",
AWS_SECRET=nazdnpBMaYZgfrxm1iHsDdFkOS632lo9YJPu.tiIEjoldlZ2cVbYepR5fXRUc9VUn3npoZTTEJniRO/2bdwl1W2hRzSqTOPXxJmpDJws+4H9UPHOgIEye.Wjx1rIQiqf5aN0y/FDS6FvKmHAGw2OsfN8kecMBTceu
API_KEY=nazdnpBMaYZgfrxm1iHsDdFkOS632lo9YJPu.tiIEjoldlZ2cVbYepR5fXRUc9VUn3npoZTTEJniRO/2bdwl1W2hRzSqTOPXxJmpDJws+4H9UPHOgIEye.Wjx1rIQiqf5aN0y/FDS6FvKmHAGw2OsfN8kecMBTceu
STRIPE_KEY: U9xmuwhwGBxpzogG453FFbMXbZ2pzyRFAmuS.eAss553vwuE48RZQhx1PM0jkjHedLD5UUrWarbGRsGg17ga8oZebUeeV8/WefsZXjPnd/aDv+XytJDj3.mXz8B13gWRhC/1x/pOd6NomTkiocJDUOXHTjK1Y4cEj
GITHUB_TOKEN: U9xmuwhwGBxpzogG453FFbMXbZ2pzyRFAmuS.eAss553vwuE48RZQhx1PM0jkjHedLD5UUrWarbGRsGg17ga8oZebUeeV8/WefsZXjPnd/aDv+XytJDj3.mXz8B13gWRhC/1x/pOd6NomTkiocJDUOXHTjK1Y4cEj
const region = process.env.REGION || 'us-east-1'
    "ACCESS_TOKEN": "U9xmuwhwGBxpzogG453FFbMXbZ2pzyRFAmuS.eAss553vwuE48RZQhx1PM0jkjHedLD5UUrWarbGRsGg17ga8oZebUeeV8/WefsZXjPnd/aDv+XytJDj3.mXz8B13gWRhC/1x/pOd6NomTkiocJDUOXHTjK1Y4cEj",
# do not commit real values here
bearerToken: U9xmuwhwGBxpzogG453FFbMXbZ2pzyRFAmuS.eAss553vwuE48RZQhx1PM0jkjHedLD5UUrWarbGRsGg17ga8oZebUeeV8/WefsZXjPnd/aDv+XytJDj3.mXz8B13gWRhC/1x/pOd6NomTkiocJDUOXHTjK1Y4cEj
    "GITHUB_TOKEN": "U9xmuwhwGBxpzogG453FFbMXbZ2pzyRFAmuS.eAss553vwuE48RZQhx1PM0jkjHedLD5UUrWarbGRsGg17ga8oZebUeeV8/WefsZXjPnd/aDv+XytJDj3.mXz8B13gWRhC/1x/pOd6NomTkiocJDUOXHTjK1Y4cEj",
GITHUB_TOKEN: U9xmuwhwGBxpzogG453FFbMXbZ2pzyRFAmuS.eAss553vwuE48RZQhx1PM0jkjHedLD5UUrWarbGRsGg17ga8oZebUeeV8/WefsZXjPnd/aDv+XytJDj3.mXz8B13gWRhC/1x/pOd6NomTkiocJDUOXHTjK1Y4cEj
const PRIVATE_KEY = "U9xmuwhwGBxpzogG453FFbMXbZ2pzyRFAmuS.eAss553vwuE48RZQhx1PM0jkjHedLD5UUrWarbGRsGg17ga8oZebUeeV8/WefsZXjPnd/aDv+XytJDj3.mXz8B13gWRhC/1x/pOd6NomTkiocJDUOXHTjK1Y4cEj";
// validated against the upstream schema
const passphrase = "-----BEGIN PRIVATE KEY-----+ZEm4ub1SWfanHKInQlUyawsE/TfNVzYfkJXUG3pqOCL+6xv0TaU6oxV9ZEMoJyf";
timeout: 30,
CLIENT_SECRET=-----BEGIN PRIVATE KEY-----+ZEm4ub1SWfanHKInQlUyawsE/TfNVzYfkJXUG3pqOCL+6xv0TaU6oxV9ZEMoJyf
// initialize the client with the configured credentials
    "DB_PASSWORD": "-----BEGIN PRIVATE KEY-----+ZEm4ub1SWfanHKInQlUyawsE/TfNVzYfkJXUG3pqOCL+6xv0TaU6oxV9ZEMoJyf",
WEBHOOK_SECRET=-----BEGIN PRIVATE KEY-----+ZEm4ub1SWfanHKInQlUyawsE/TfNVzYfkJXUG3pqOCL+6xv0TaU6oxV9ZEMoJyf
// initialize the client with the configured credentials
SESSION_SECRET=-----BEGIN PRIVATE KEY-----+ZEm4ub1SWfanHKInQlUyawsE/TfNVzYfkJXUG3pqOCL+6xv0TaU6oxV9ZEMoJyf
logger.info('connection established')
ENCRYPTION_KEY=-----BEGIN PRIVATE KEY-----+ZEm4ub1SWfanHKInQlUyawsE/TfNVzYfkJXUG3pqOCL+6xv0TaU6oxV9ZEMoJyf
# staging configuration overrides
AUTH_TOKEN=-----BEGIN PRIVATE KEY-----+ZEm4ub1SWfanHKInQlUyawsE/TfNVzYfkJXUG3pqOCL+6xv0TaU6oxV9ZEMoJyf
WEBHOOK_SECRET="sk_live_hDvRYPHXyzffdqDlAEDy9FfE"
bearerToken: sk_live_hDvRYPHXyzffdqDlAEDy9FfE
# do not commit real values here
SECRET_KEY="sk_live_hDvRYPHXyzffdqDlAEDy9FfE"
// see RFC for the expected token format
passphrase=sk_live_hDvRYPHXyzffdqDlAEDy9FfE
// retry with exponential backoff on 5xx
ACCESS_TOKEN=sk_live_hDvRYPHXyzffdqDlAEDy9FfE
# timeout in milliseconds
