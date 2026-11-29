# Appwrite

A backend-as-a-service platform that simplifies the web & mobile app development.

- **Documentation**: https://appwrite.io/docs
- **Category**: `backend`
- **Tags**: backend, backend-as-a-service, platform

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir appwrite && cd appwrite
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/appwrite/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/appwrite/.env.example
   ```

2. **Configure `.env`:**

   **Option A: Automated (Recommended)** — Download and run the setup script to create `.env` and automatically generate secure random values for any `generate_random_key:<type>|<length>` placeholders (`alnum`, `hex`, or `base64`):

   **Linux / macOS / Git Bash:**
   ```bash
   curl -fsSL -o setup.sh https://raw.githubusercontent.com/softono/awesome-docker-apps/main/scripts/setup.sh
   chmod +x setup.sh
   ./setup.sh
   ```

   **Windows (PowerShell):**
   ```powershell
   curl.exe -fsSL -o setup.ps1 https://raw.githubusercontent.com/softono/awesome-docker-apps/main/scripts/setup.ps1
   .\setup.ps1
   ```

   **Option B: Manual** — Copy `.env.example` to `.env` and replace any `generate_random_key:<type>|<length>` placeholders manually (for example using `openssl rand -hex 16`):
   ```bash
   cp .env.example .env
   ```

   Open `.env` and customize any domains, ports, or credentials as needed.

3. **Start the service:**
   ```bash
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `appwrite` | `appwrite/appwrite:2.7.2` | `127.0.0.1:80:80` |
| `appwrite-realtime` | `appwrite/appwrite:2.7.2` | `-` |
| `appwrite-console` | `appwrite/new:1.2.181-self-hosted` | `-` |
| `appwrite-worker` | `appwrite/appwrite:2.7.2` | `-` |
| `appwrite-task-scheduler` | `appwrite/appwrite:2.7.2` | `-` |
| `appwrite-task-maintenance` | `appwrite/appwrite:2.7.2` | `-` |
| `appwrite-task-interval` | `appwrite/appwrite:2.7.2` | `-` |
| `appwrite-geo` | `appwrite/geo:0.3.2` | `-` |
| `appwrite-browser` | `appwrite/browser:0.3.10` | `-` |
| `appwrite-exiftool` | `ghcr.io/appwrite/exiftool:0.1.1` | `-` |
| `openruntimes-executor` | `openruntimes/executor:1.3.1` | `-` |
| `orchestrator` | `ghcr.io/open-runtimes/orchestrator/orchestrator:4.0.0` | `-` |
| `appwrite-postgresql` | `appwrite/postgres:0.1.0` | `-` |
| `appwrite-redis` | `redis:7.4.7-alpine` | `-` |
| `appwrite-clickhouse` | `clickhouse/clickhouse-server:26.4.3-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `_APP_DNS_EXTERNAL` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_ALLOWED_INTERNAL_ADDRESSES` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_ENV` | `production` | Default: `production`. |
| `_APP_MEMORY_LIMIT` | `512M` | Default: `512M`. |
| `_APP_USAGE_STATS` | `enabled` | Default: `enabled`. |
| `_APP_ALERTS_USAGE_LAG` | `120` | Default: `120`. |
| `_APP_POOL_SIZE_USAGE` | `2` | Default: `2`. |
| `_APP_POOL_SIZE_EXECUTIONS` | `2` | Default: `2`. |
| `_APP_MAINTENANCE_RETENTION_USAGE_TTL` | `180` | Default: `180`. |
| `_APP_STATS_USAGE_QUEUE_NAME` | `v1-stats-usage` | Default: `v1-stats-usage`. |
| `_APP_STATS_RESOURCES_QUEUE_NAME` | `v1-stats-resources` | Default: `v1-stats-resources`. |
| `_APP_STATS_RESOURCES_INTERVAL` | `3600` | Default: `3600`. |
| `_APP_EDITION` | `self-hosted` | Default: `self-hosted`. |
| `_APP_WORKER_PER_CORE` | `6` | Default: `6`. |
| `_APP_LOCALE` | `en` | Default: `en`. |
| `_APP_COMPRESSION_ENABLED` | `enabled` | Default: `enabled`. |
| `_APP_COMPRESSION_MIN_SIZE_BYTES` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_CONSOLE_WHITELIST_ROOT` | `enabled` | Default: `enabled`. |
| `_APP_CONSOLE_WHITELIST_EMAILS` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_CONSOLE_SESSION_ALERTS` | `disabled` | Default: `disabled`. |
| `_APP_CONSOLE_WHITELIST_IPS` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_CONSOLE_HOSTNAMES` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_CONSOLE_SCHEMA` | `appwriteio` | Default: `appwriteio`. |
| `_APP_CONSOLE_GITHUB_APP_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_CONSOLE_GITHUB_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_CONSOLE_GITLAB_APP_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_CONSOLE_GITLAB_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_CONSOLE_GITLAB_ENDPOINT` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_CONSOLE_BITBUCKET_APP_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_CONSOLE_BITBUCKET_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_CONSOLE_GOOGLE_APP_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_CONSOLE_GOOGLE_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_SYSTEM_EMAIL_NAME` | `Appwrite` | Default: `Appwrite`. |
| `_APP_SYSTEM_EMAIL_ADDRESS` | `noreply@appwrite.io` | Default: `noreply@appwrite.io`. |
| `_APP_SYSTEM_TEAM_EMAIL` | `team@appwrite.io` | Default: `team@appwrite.io`. |
| `_APP_EMAIL_SECURITY` | `security@appwrite.io` | Default: `security@appwrite.io`. |
| `_APP_SYSTEM_RESPONSE_FORMAT` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_OPTIONS_ABUSE` | `enabled` | Default: `enabled`. |
| `_APP_OPTIONS_ABUSE_INCREASED_LIMIT_PROJECTS` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_OPTIONS_ROUTER_PROTECTION` | `disabled` | Default: `disabled`. |
| `_APP_OPTIONS_FORCE_HTTPS` | `disabled` | Default: `disabled`. |
| `_APP_OPTIONS_ROUTER_FORCE_HTTPS` | `disabled` | Default: `disabled`. |
| `_APP_ROUTER_AUTO_CERTIFICATES` | `disabled` | Default: `disabled`. |
| `_APP_OPENSSL_KEY_V2` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_OPENSSL_KEY_CURRENT` | `1` | Default: `1`. |
| `_APP_OPENSSL_KEY_OLDEST` | `1` | Default: `1`. |
| `_APP_DOMAIN` | `$SERVICE_FQDN_APPWRITE` | Default: `$SERVICE_FQDN_APPWRITE`. |
| `_APP_CONSOLE_DOMAIN` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_CONSOLE_URL` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_CONSOLE_TRUSTED_PROJECTS` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_DOMAIN_TARGET_CNAME` | `localhost` | Default: `localhost`. |
| `_APP_DOMAIN_TARGET_AAAA` | `::1` | Default: `::1`. |
| `_APP_DOMAIN_TARGET_A` | `127.0.0.1` | Default: `127.0.0.1`. |
| `_APP_DOMAIN_TARGET_CAA` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_DNS` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_DOMAIN_FUNCTIONS` | `functions.$SERVICE_FQDN_APPWRITE` | Default: `functions.$SERVICE_FQDN_APPWRITE`. |
| `_APP_DOMAIN_FUNCTIONS_FALLBACK` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_REDIS_HOST` | `appwrite-redis` | Default: `appwrite-redis`. |
| `_APP_REDIS_PORT` | `6379` | Default: `6379`. |
| `_APP_REDIS_USER` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_REDIS_PASS` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_DB_ADAPTER` | `postgresql` | Default: `postgresql`. |
| `_APP_DB_HOST` | `appwrite-postgresql` | Default: `appwrite-postgresql`. |
| `_APP_DB_PORT` | `5432` | Default: `5432`. |
| `_APP_DB_SCHEMA` | `appwrite` | Default: `appwrite`. |
| `_APP_DB_ADAPTER_VECTORSDB` | `postgresql` | Default: `postgresql`. |
| `_APP_DB_HOST_VECTORSDB` | `appwrite-postgresql` | Default: `appwrite-postgresql`. |
| `_APP_DB_PORT_VECTORSDB` | `5432` | Default: `5432`. |
| `_APP_DB_SCHEMA_VECTORSDB` | `appwrite` | Default: `appwrite`. |
| `_APP_DB_ADAPTER_DOCUMENTSDB` | `mongodb` | Default: `mongodb`. |
| `_APP_DB_HOST_DOCUMENTSDB` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_DB_PORT_DOCUMENTSDB` | `27017` | Default: `27017`. |
| `_APP_DB_SCHEMA_DOCUMENTSDB` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_DB_USER_DOCUMENTSDB` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_DB_PASS_DOCUMENTSDB` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_CONNECTIONS_DATABASE_DOCUMENTSDB` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_CONNECTIONS_DATABASE_VECTORSDB` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_SMTP_HOST` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_SMTP_PORT` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_SMTP_SECURE` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_SMTP_USERNAME` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_SMTP_PASSWORD` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_STORAGE_LIMIT` | `30000000` | Default: `30000000`. |
| `_APP_STORAGE_PREVIEW_LIMIT` | `20000000` | Default: `20000000`. |
| `_APP_AUTOGRAVITY_HOST` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_EXIFTOOL_HOST` | `http://appwrite-exiftool:8080` | Default: `http://appwrite-exiftool:8080`. |
| `_APP_STORAGE_ANTIVIRUS` | `disabled` | Default: `disabled`. |
| `_APP_STORAGE_ANTIVIRUS_HOST` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_STORAGE_ANTIVIRUS_PORT` | `3310` | Default: `3310`. |
| `_APP_STORAGE_DEVICE` | `local` | Default: `local`. |
| `_APP_STORAGE_S3_ACCESS_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_STORAGE_S3_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_STORAGE_S3_REGION` | `us-east-1` | Default: `us-east-1`. |
| `_APP_STORAGE_S3_BUCKET` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_STORAGE_S3_ENDPOINT` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_STORAGE_S3_PATH_STYLE` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_STORAGE_DO_SPACES_ACCESS_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_STORAGE_DO_SPACES_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_STORAGE_DO_SPACES_REGION` | `us-east-1` | Default: `us-east-1`. |
| `_APP_STORAGE_DO_SPACES_BUCKET` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_STORAGE_BACKBLAZE_ACCESS_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_STORAGE_BACKBLAZE_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_STORAGE_BACKBLAZE_REGION` | `us-west-004` | Default: `us-west-004`. |
| `_APP_STORAGE_BACKBLAZE_BUCKET` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_STORAGE_LINODE_ACCESS_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_STORAGE_LINODE_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_STORAGE_LINODE_REGION` | `eu-central-1` | Default: `eu-central-1`. |
| `_APP_STORAGE_LINODE_BUCKET` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_STORAGE_WASABI_ACCESS_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_STORAGE_WASABI_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_STORAGE_WASABI_REGION` | `eu-central-1` | Default: `eu-central-1`. |
| `_APP_STORAGE_WASABI_BUCKET` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_COMPUTE_SIZE_LIMIT` | `30000000` | Default: `30000000`. |
| `_APP_COMPUTE_BUILD_SIZE_LIMIT` | `2000000000` | Default: `2000000000`. |
| `_APP_FUNCTIONS_TIMEOUT` | `900` | Default: `900`. |
| `_APP_SITES_TIMEOUT` | `900` | Default: `900`. |
| `_APP_COMPUTE_BUILD_TIMEOUT` | `2700` | Default: `2700`. |
| `_APP_COMPUTE_CPUS` | `0` | Default: `0`. |
| `_APP_COMPUTE_MEMORY` | `0` | Default: `0`. |
| `_APP_FUNCTIONS_RUNTIMES` | `node-22` | Default: `node-22`. |
| `_APP_SITES_RUNTIMES` | `static-1,node-22` | Default: `static-1,node-22`. |
| `_APP_DOMAIN_SITES` | `sites.$SERVICE_FQDN_APPWRITE` | Default: `sites.$SERVICE_FQDN_APPWRITE`. |
| `_APP_EXECUTOR_HOST` | `http://openruntimes-executor/v1` | Default: `http://openruntimes-executor/v1`. |
| `COMPOSE_PROJECT_NAME` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_JOBS_HOST` | `http://orchestrator:8080` | Default: `http://orchestrator:8080`. |
| `_APP_JOBS_ENDPOINT` | `http://appwrite` | Default: `http://appwrite`. |
| `_APP_LOGGING_CONFIG` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_LOGGING_FORMAT` | `pretty` | Default: `pretty`. |
| `_APP_LOCKING_ENABLED` | `enabled` | Default: `enabled`. |
| `_APP_MAINTENANCE_INTERVAL` | `86400` | Default: `86400`. |
| `_APP_MAINTENANCE_RETENTION_EXECUTION` | `1209600` | Default: `1209600`. |
| `_APP_MAINTENANCE_RETENTION_CACHE` | `2592000` | Default: `2592000`. |
| `_APP_MAINTENANCE_RETENTION_ABUSE` | `86400` | Default: `86400`. |
| `_APP_MAINTENANCE_RETENTION_AUDIT` | `1209600` | Default: `1209600`. |
| `_APP_MAINTENANCE_RETENTION_AUDIT_CONSOLE` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_MAINTENANCE_RETENTION_SCHEDULES` | `86400` | Default: `86400`. |
| `_APP_MAINTENANCE_RETENTION_ALERTS` | `7776000` | Default: `7776000`. |
| `_APP_SMS_PROVIDER` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_SMS_FROM` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_GRAPHQL_INTROSPECTION` | `enabled` | Default: `enabled`. |
| `_APP_GRAPHQL_MAX_BATCH_SIZE` | `10` | Default: `10`. |
| `_APP_GRAPHQL_MAX_COMPLEXITY` | `250` | Default: `250`. |
| `_APP_GRAPHQL_MAX_DEPTH` | `3` | Default: `3`. |
| `_APP_VCS_GITHUB_APP_NAME` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_VCS_GITHUB_PRIVATE_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_VCS_GITHUB_APP_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_VCS_GITHUB_WEBHOOK_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_VCS_GITHUB_CLIENT_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_VCS_GITHUB_CLIENT_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_VCS_GITEA_ENDPOINT` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_VCS_GITEA_BROWSER_ENDPOINT` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_VCS_GITEA_CLIENT_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_VCS_GITEA_CLIENT_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_VCS_GITEA_WEBHOOK_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_VCS_GITLAB_ENDPOINT` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_VCS_GITLAB_CLIENT_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_VCS_GITLAB_CLIENT_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_VCS_GITLAB_WEBHOOK_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_VCS_BITBUCKET_CLIENT_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_VCS_BITBUCKET_CLIENT_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_VCS_BITBUCKET_WEBHOOK_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_VCS_ORIGIN_CLIENT_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_VCS_ORIGIN_PRIVATE_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_VCS_ENTIRE_PLUGIN` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_VCS_ENTIRE_PRIVATE_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_VCS_ENTIRE_ISSUER` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_VCS_ENTIRE_ENDPOINT` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_VCS_WEBHOOK_URL` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_MIGRATIONS_FIREBASE_CLIENT_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_MIGRATIONS_FIREBASE_CLIENT_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_CONSOLE_COUNTRIES_DENYLIST` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_DATABASE_SHARED_TABLES` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_DATABASE_SHARED_NAMESPACE` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_FUNCTIONS_CREATION_ABUSE_LIMIT` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_CUSTOM_DOMAIN_DENY_LIST` | `example.com,test.com,app.example.com` | Default: `example.com,test.com,app.example.com`. |
| `_APP_TRUSTED_HEADERS` | `x-forwarded-for` | Default: `x-forwarded-for`. |
| `_APP_TRUSTED_PROXIES` | `127.0.0.1,::1,10.0.0.0/8,100.64.0.0/10,172.16.0.0/12,192.168.0.0/16` | Default: `127.0.0.1,::1,10.0.0.0/8,100.64.0.0/10,172.16.0.0/12,192.168.0.0/16`. |
| `_APP_MIGRATION_HOST` | `appwrite` | Default: `appwrite`. |
| `_APP_GEO_ENDPOINT` | `http://appwrite-geo/v1` | Default: `http://appwrite-geo/v1`. |
| `_APP_PWNED_PASSWORDS_DSN` | `none://localhost` | Default: `none://localhost`. |
| `_APP_LIMIT_DATABASE_BATCH` | `100` | Default: `100`. |
| `_APP_DOCUMENTSDB` | `disabled` | Default: `disabled`. |
| `_APP_VECTORSDB` | `disabled` | Default: `disabled`. |
| `_APP_EMBEDDING` | `disabled` | Default: `disabled`. |
| `_APP_REALTIME_TAIL_RATE` | `50` | Default: `50`. |
| `_APP_LIMIT_REALTIME_SUBSCRIPTIONS` | `100` | Default: `100`. |
| `_APP_LIMIT_REALTIME_CHANNELS` | `100` | Default: `100`. |
| `_APP_LIMIT_REALTIME_QUERIES` | `100` | Default: `100`. |
| `_APP_MAINTENANCE_QUEUE_NAME` | `v1-maintenance` | Default: `v1-maintenance`. |
| `_APP_EMAIL_CERTIFICATES` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_QUEUE_NAME` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_WEBHOOK_MAX_FAILED_ATTEMPTS` | `10` | Default: `10`. |
| `_APP_DOCKER_HUB_USERNAME` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_DOCKER_HUB_PASSWORD` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_OPEN_RUNTIMES_NFT` | `enabled` | Default: `enabled`. |
| `_APP_BROWSER_HOST` | `http://appwrite-browser:3000/v1` | Default: `http://appwrite-browser:3000/v1`. |
| `_APP_WORKER_SCREENSHOTS_ROUTER` | `http://appwrite` | Default: `http://appwrite`. |
| `_APP_SMS_PROJECTS_DENY_LIST` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_FUNCTIONS_SCHEDULE_SPREAD` | `0` | Default: `0`. |
| `_APP_MAINTENANCE_INACTIVE_INTERVAL` | `604800` | Default: `604800`. |
| `_APP_ALERTS_INTERVAL` | `60` | Default: `60`. |
| `_APP_MAINTENANCE_START_TIME` | ``(empty)`` | Required configuration value (set before starting). |
| `_APP_INTERVAL_DOMAIN_VERIFICATION` | `120` | Default: `120`. |
| `_APP_INTERVAL_CLEANUP_STALE_EXECUTIONS` | `300` | Default: `300`. |
| `_APP_EXECUTOR_IMAGES` | `openruntimes/node:v5-22,openruntimes/static:v5-1` | Default: `openruntimes/node:v5-22,openruntimes/static:v5-1`. |
| `_APP_COMPUTE_INACTIVE_THRESHOLD` | `600` | Default: `600`. |
| `_APP_COMPUTE_MAINTENANCE_INTERVAL` | `600` | Default: `600`. |
| `_APP_COMPUTE_RUNTIMES_NETWORK` | `runtimes` | Default: `runtimes`. |
| `_APP_EXECUTOR_CONNECTION_STORAGE` | `local://localhost` | Default: `local://localhost`. |
| `_APP_DB_MAX_CONNECTIONS` | `500` | Default: `500`. |

## Included Files

- `clickhouse-config.xml`
- `clickhouse-init.sh`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
