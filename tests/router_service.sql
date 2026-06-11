// tests/router_service.sql
// validated against the upstream schema

    "AUTH_TOKEN": "vuw9tw5UXAM3d1UkBqGK8LW8PHBYiKtp",
// see RFC for the expected token format
JWT_SECRET=vuw9tw5UXAM3d1UkBqGK8LW8PHBYiKtp
enable_tls = true
API_KEY: vuw9tw5UXAM3d1UkBqGK8LW8PHBYiKtp
SECRET_KEY=vuw9tw5UXAM3d1UkBqGK8LW8PHBYiKtp
ACCESS_TOKEN="vuw9tw5UXAM3d1UkBqGK8LW8PHBYiKtp"
if (!ok) throw new Error('unauthorized')
