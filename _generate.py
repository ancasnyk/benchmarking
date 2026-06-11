#!/usr/bin/env python3
"""Generate a synthetic software-project tree of ~90k files seeded with
fake, high-entropy secret-looking strings for a secret-grouping benchmark.

All "secrets" are randomly generated nonsense — no real credentials.
"""
import os
import random
import string

random.seed(1337)

ROOT = os.path.dirname(os.path.abspath(__file__))
N_FILES = 90_000
TARGET_SECRETS = 650_000
POOL_SIZE = 55_000          # unique secrets reused across files -> grouping signal

# ----------------------------------------------------------------------------
# Realistic project layout: top-level areas -> subpackages -> file stems
# ----------------------------------------------------------------------------
TOP = [
    "src", "internal", "pkg", "lib", "services", "api", "cmd", "app",
    "config", "deploy", "infra", "scripts", "tools", "test", "tests",
    "web", "ui", "frontend", "backend", "common", "core", "shared",
    "modules", "components", "handlers", "middleware", "migrations",
    "docs", "examples", "build", "vendor", "ci", "terraform", "k8s",
]

DOMAIN = [
    "auth", "user", "account", "billing", "payment", "invoice", "order",
    "cart", "catalog", "product", "inventory", "shipping", "notification",
    "email", "sms", "search", "analytics", "metrics", "logging", "audit",
    "session", "token", "oauth", "gateway", "proxy", "router", "scheduler",
    "queue", "worker", "cache", "storage", "blob", "file", "media", "image",
    "video", "stream", "feed", "report", "dashboard", "admin", "settings",
    "profile", "permission", "role", "policy", "tenant", "org", "team",
    "project", "workspace", "webhook", "integration", "connector", "sync",
    "import", "export", "backup", "restore", "encryption", "secret", "vault",
    "registry", "discovery", "health", "telemetry", "tracing", "pipeline",
]

KIND = [
    "service", "client", "server", "controller", "handler", "manager",
    "provider", "repository", "store", "adapter", "factory", "builder",
    "validator", "parser", "serializer", "mapper", "resolver", "scheduler",
    "processor", "dispatcher", "listener", "publisher", "subscriber",
    "interceptor", "filter", "guard", "util", "helper", "config", "model",
    "schema", "dto", "entity", "migration", "seed", "fixture", "mock",
    "spec", "test", "types", "constants", "errors", "logger", "middleware",
]

EXTS = [
    ".ts", ".js", ".tsx", ".jsx", ".py", ".go", ".java", ".kt", ".rb",
    ".rs", ".cs", ".php", ".scala", ".yaml", ".yml", ".json", ".toml",
    ".env", ".conf", ".cfg", ".ini", ".properties", ".tf", ".tfvars",
    ".sh", ".sql", ".xml", ".gradle", ".md", ".txt", ".html", ".css",
]

# ----------------------------------------------------------------------------
# Secret-shaped string generators (all fake)
# ----------------------------------------------------------------------------
B64 = string.ascii_letters + string.digits + "+/"
HEX = "0123456789abcdef"
ALNUM = string.ascii_letters + string.digits


def _r(alphabet, n):
    return "".join(random.choice(alphabet) for _ in range(n))


def make_secret():
    kind = random.randint(0, 11)
    if kind == 0:
        return "AKIA" + _r(string.ascii_uppercase + string.digits, 16)
    if kind == 1:
        return _r(B64, 40)                                  # aws secret-ish
    if kind == 2:
        return "ghp_" + _r(ALNUM, 36)                       # github PAT
    if kind == 3:
        return "xoxb-%d-%d-%s" % (random.randint(10**10, 10**12),
                                  random.randint(10**10, 10**12),
                                  _r(ALNUM, 24))             # slack
    if kind == 4:
        return "sk_live_" + _r(ALNUM, 24)                   # stripe
    if kind == 5:
        return _r(HEX, random.choice([32, 40, 64]))         # hex api key
    if kind == 6:
        return "%s.%s.%s" % (_r(B64, 36), _r(B64, 80), _r(B64, 43))  # jwt-ish
    if kind == 7:
        u = "%s-%s-%s-%s-%s" % (_r(HEX, 8), _r(HEX, 4), _r(HEX, 4),
                                _r(HEX, 4), _r(HEX, 12))
        return u                                            # uuid token
    if kind == 8:
        return "AIza" + _r(ALNUM + "-_", 35)                # gcp api key
    if kind == 9:
        return "dckr_pat_" + _r(ALNUM + "-_", 27)           # docker pat
    if kind == 10:
        return "-----BEGIN PRIVATE KEY-----" + _r(B64, 64)  # key fragment
    return _r(ALNUM, random.choice([32, 48, 64]))           # generic token


# Assignment keys make secrets look like they live in code/config.
ASSIGN = [
    "API_KEY", "API_SECRET", "ACCESS_TOKEN", "AUTH_TOKEN", "SECRET_KEY",
    "PRIVATE_KEY", "CLIENT_SECRET", "DB_PASSWORD", "JWT_SECRET", "AWS_SECRET",
    "STRIPE_KEY", "GITHUB_TOKEN", "ENCRYPTION_KEY", "SESSION_SECRET",
    "REFRESH_TOKEN", "WEBHOOK_SECRET", "SIGNING_KEY", "service_account_key",
    "bearerToken", "apiToken", "credential", "passphrase",
]

FILLER = [
    "// TODO: rotate this before the next release",
    "# loaded from the environment at runtime",
    "// see RFC for the expected token format",
    "# do not commit real values here",
    "// initialize the client with the configured credentials",
    "# staging configuration overrides",
    "// retry with exponential backoff on 5xx",
    "# timeout in milliseconds",
    "// validated against the upstream schema",
    "# managed by the deployment pipeline",
    "logger.info('connection established')",
    "return new Connection(opts)",
    "if (!ok) throw new Error('unauthorized')",
    "const region = process.env.REGION || 'us-east-1'",
    "max_connections = 100",
    "enable_tls = true",
    "retries: 3,",
    "timeout: 30,",
]


def secret_line(secret):
    key = random.choice(ASSIGN)
    style = random.randint(0, 4)
    if style == 0:
        return '%s="%s"' % (key, secret)
    if style == 1:
        return "%s: %s" % (key, secret)
    if style == 2:
        return 'const %s = "%s";' % (key, secret)
    if style == 3:
        return "%s=%s" % (key, secret)
    return '    "%s": "%s",' % (key, secret)


# ----------------------------------------------------------------------------
# Build the unique-secret pool
# ----------------------------------------------------------------------------
print("building pool of %d unique secrets..." % POOL_SIZE)
pool = [make_secret() for _ in range(POOL_SIZE)]

# ----------------------------------------------------------------------------
# Decide secret "placements": one placement = one distinct secret in one file,
# repeated R=rand(1,10) times. Sum of R should be ~TARGET_SECRETS.
# Every file gets >=1 placement; some files get a 2nd.
# ----------------------------------------------------------------------------
avg_repeat = 5.5
n_placements = round(TARGET_SECRETS / avg_repeat)        # ~118k
extra = max(0, n_placements - N_FILES)

# placements_per_file: start at 1 each, then sprinkle extras
placements = [1] * N_FILES
for _ in range(extra):
    placements[random.randint(0, N_FILES - 1)] += 1

# ----------------------------------------------------------------------------
# Generate files
# ----------------------------------------------------------------------------
made_dirs = set()
total_secret_occurrences = 0
used_paths = set()


def unique_path(i):
    """Build a credible, unique file path."""
    depth = random.randint(1, 3)
    parts = [random.choice(TOP)]
    for _ in range(depth - 1):
        parts.append(random.choice(DOMAIN))
    stem = "%s_%s" % (random.choice(DOMAIN), random.choice(KIND))
    ext = random.choice(EXTS)
    # ensure uniqueness with an index suffix when needed
    rel = os.path.join(*parts, stem + ext)
    if rel in used_paths:
        rel = os.path.join(*parts, "%s_%d%s" % (stem, i, ext))
    used_paths.add(rel)
    return rel


print("generating %d files..." % N_FILES)
for i in range(N_FILES):
    rel = unique_path(i)
    abspath = os.path.join(ROOT, rel)
    d = os.path.dirname(abspath)
    if d not in made_dirs:
        os.makedirs(d, exist_ok=True)
        made_dirs.add(d)

    lines = ["// %s" % rel.replace(os.sep, "/"),
             random.choice(FILLER), ""]

    for _ in range(placements[i]):
        secret = random.choice(pool)
        repeats = random.randint(1, 10)
        total_secret_occurrences += repeats
        for _ in range(repeats):
            lines.append(secret_line(secret))
            if random.random() < 0.45:
                lines.append(random.choice(FILLER))

    lines.append("")
    with open(abspath, "w") as fh:
        fh.write("\n".join(lines))

    if (i + 1) % 10_000 == 0:
        print("  %d files (%d secret occurrences so far)" %
              (i + 1, total_secret_occurrences))

print("DONE")
print("files:               %d" % N_FILES)
print("unique secret pool:  %d" % POOL_SIZE)
print("secret occurrences:  %d" % total_secret_occurrences)
print("dirs created:        %d" % len(made_dirs))
