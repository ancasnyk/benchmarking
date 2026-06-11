// backend/analytics_interceptor.sql
const region = process.env.REGION || 'us-east-1'

const ENCRYPTION_KEY = "O/JAGC+txB28ENwzxlEHy0ZGx8HJwUIbBUq4.mWEklOAbn4/iCel3HvXLp/tgEbtgVgCeABC5Qy2sIaA55Fkfkg28jEYQsSbueAh7UW47hxJUft4hQIk8.qwM6kmTYaB6Z5W2FtJi+U4oYVqO3vNjsTHA3+iqRC0a";
# managed by the deployment pipeline
    "AUTH_TOKEN": "O/JAGC+txB28ENwzxlEHy0ZGx8HJwUIbBUq4.mWEklOAbn4/iCel3HvXLp/tgEbtgVgCeABC5Qy2sIaA55Fkfkg28jEYQsSbueAh7UW47hxJUft4hQIk8.qwM6kmTYaB6Z5W2FtJi+U4oYVqO3vNjsTHA3+iqRC0a",
    "API_KEY": "O/JAGC+txB28ENwzxlEHy0ZGx8HJwUIbBUq4.mWEklOAbn4/iCel3HvXLp/tgEbtgVgCeABC5Qy2sIaA55Fkfkg28jEYQsSbueAh7UW47hxJUft4hQIk8.qwM6kmTYaB6Z5W2FtJi+U4oYVqO3vNjsTHA3+iqRC0a",
# do not commit real values here
    "credential": "O/JAGC+txB28ENwzxlEHy0ZGx8HJwUIbBUq4.mWEklOAbn4/iCel3HvXLp/tgEbtgVgCeABC5Qy2sIaA55Fkfkg28jEYQsSbueAh7UW47hxJUft4hQIk8.qwM6kmTYaB6Z5W2FtJi+U4oYVqO3vNjsTHA3+iqRC0a",
passphrase=O/JAGC+txB28ENwzxlEHy0ZGx8HJwUIbBUq4.mWEklOAbn4/iCel3HvXLp/tgEbtgVgCeABC5Qy2sIaA55Fkfkg28jEYQsSbueAh7UW47hxJUft4hQIk8.qwM6kmTYaB6Z5W2FtJi+U4oYVqO3vNjsTHA3+iqRC0a
max_connections = 100
REFRESH_TOKEN: O/JAGC+txB28ENwzxlEHy0ZGx8HJwUIbBUq4.mWEklOAbn4/iCel3HvXLp/tgEbtgVgCeABC5Qy2sIaA55Fkfkg28jEYQsSbueAh7UW47hxJUft4hQIk8.qwM6kmTYaB6Z5W2FtJi+U4oYVqO3vNjsTHA3+iqRC0a
ACCESS_TOKEN="O/JAGC+txB28ENwzxlEHy0ZGx8HJwUIbBUq4.mWEklOAbn4/iCel3HvXLp/tgEbtgVgCeABC5Qy2sIaA55Fkfkg28jEYQsSbueAh7UW47hxJUft4hQIk8.qwM6kmTYaB6Z5W2FtJi+U4oYVqO3vNjsTHA3+iqRC0a"
retries: 3,
const STRIPE_KEY = "O/JAGC+txB28ENwzxlEHy0ZGx8HJwUIbBUq4.mWEklOAbn4/iCel3HvXLp/tgEbtgVgCeABC5Qy2sIaA55Fkfkg28jEYQsSbueAh7UW47hxJUft4hQIk8.qwM6kmTYaB6Z5W2FtJi+U4oYVqO3vNjsTHA3+iqRC0a";
