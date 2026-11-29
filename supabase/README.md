# Supabase

The open source Firebase alternative.

- **Documentation**: https://supabase.io
- **Category**: `backend`
- **Tags**: firebase, alternative, open-source

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir supabase && cd supabase
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/supabase/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/supabase/.env.example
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
| `supabase-envoy` | `envoyproxy/envoy:v1.39.6` | `127.0.0.1:8000:8000` |
| `supabase-studio` | `supabase/studio:2026.11.02-sha-a05e7ec` | `-` |
| `supabase-db` | `supabase/postgres:17.11.0.019` | `-` |
| `supabase-analytics` | `supabase/logflare:1.50.15` | `-` |
| `supabase-vector` | `timberio/vector:0.61.0-alpine` | `-` |
| `supabase-rest` | `postgrest/postgrest:v14.18` | `-` |
| `supabase-auth` | `supabase/gotrue:v2.197.0` | `-` |
| `realtime-dev` | `supabase/realtime:v2.158.3` | `-` |
| `supabase-minio` | `pgsty/silo:RELEASE.2026-10-15T00-00-00Z` | `-` |
| `minio-createbucket` | `pgsty/silo:RELEASE.2026-10-15T00-00-00Z` | `-` |
| `supabase-storage` | `supabase/storage-api:v1.89.12` | `-` |
| `imgproxy` | `darthsim/imgproxy:v4.0.23` | `-` |
| `supabase-meta` | `supabase/postgres-meta:v0.100.0` | `-` |
| `supabase-edge-functions` | `supabase/edge-runtime:v1.78.1` | `-` |
| `supabase-supavisor` | `supabase/supavisor:2.10.0` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_PASSWORD_JWT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_SUPABASEANON_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_SUPABASESERVICE_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `SUPABASE_PUBLISHABLE_KEY` | ``(empty)`` | Optional configuration value. |
| `SUPABASE_SECRET_KEY` | ``(empty)`` | Optional configuration value. |
| `ANON_KEY_ASYMMETRIC` | ``(empty)`` | Optional configuration value. |
| `SERVICE_ROLE_KEY_ASYMMETRIC` | ``(empty)`` | Optional configuration value. |
| `SERVICE_URL_SUPABASEENVOY` | `http://127.0.0.1:8000` | Public/local URL for the service. |
| `SERVICE_USER_ADMIN` | `admin` | Default username. |
| `SERVICE_PASSWORD_ADMIN` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_HOST` | `supabase-db` | Default: `supabase-db`. |
| `POSTGRES_PORT` | `5432` | Default: `5432`. |
| `POSTGRES_DB` | `postgres` | Default: `postgres`. |
| `PGRST_DB_SCHEMAS` | `public,graphql_public` | Default: `public,graphql_public`. |
| `PGRST_DB_MAX_ROWS` | `1000` | Default: `1000`. |
| `PGRST_DB_EXTRA_SEARCH_PATH` | `public` | Default: `public`. |
| `STUDIO_DEFAULT_ORGANIZATION` | `Default Organization` | Default: `Default Organization`. |
| `STUDIO_DEFAULT_PROJECT` | `Default Project` | Default: `Default Project`. |
| `SERVICE_PASSWORD_PGMETACRYPTO` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_LOGFLAREPRIVATE` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `OPENAI_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `JWT_EXPIRY` | `3600` | Default: `3600`. |
| `POSTGRES_HOSTNAME` | `supabase-db` | Default: `supabase-db`. |
| `SERVICE_PASSWORD_LOGFLARE` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `PGRST_JWT_SECRET` | `${SERVICE_PASSWORD_JWT` | Default: `${SERVICE_PASSWORD_JWT`. |
| `API_EXTERNAL_URL` | `${SERVICE_URL_SUPABASEENVOY` | Default: `${SERVICE_URL_SUPABASEENVOY`. |
| `GOTRUE_SITE_URL` | `${SERVICE_URL_SUPABASEENVOY` | Default: `${SERVICE_URL_SUPABASEENVOY`. |
| `ADDITIONAL_REDIRECT_URLS` | ``(empty)`` | Required configuration value (set before starting). |
| `DISABLE_SIGNUP` | `false` | Default: `false`. |
| `JWT_KEYS` | `[]` | Default: `[]`. |
| `ENABLE_EMAIL_SIGNUP` | `true` | Default: `true`. |
| `ENABLE_ANONYMOUS_USERS` | `false` | Default: `false`. |
| `ENABLE_EMAIL_AUTOCONFIRM` | `false` | Default: `false`. |
| `SMTP_ADMIN_EMAIL` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_HOST` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_PORT` | `587` | Default: `587`. |
| `SMTP_USER` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_PASS` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_SENDER_NAME` | ``(empty)`` | Required configuration value (set before starting). |
| `MAILER_URLPATHS_INVITE` | `/auth/v1/verify` | Default: `/auth/v1/verify`. |
| `MAILER_URLPATHS_CONFIRMATION` | `/auth/v1/verify` | Default: `/auth/v1/verify`. |
| `MAILER_URLPATHS_RECOVERY` | `/auth/v1/verify` | Default: `/auth/v1/verify`. |
| `MAILER_URLPATHS_EMAIL_CHANGE` | `/auth/v1/verify` | Default: `/auth/v1/verify`. |
| `MAILER_TEMPLATES_INVITE` | ``(empty)`` | Required configuration value (set before starting). |
| `MAILER_TEMPLATES_CONFIRMATION` | ``(empty)`` | Required configuration value (set before starting). |
| `MAILER_TEMPLATES_RECOVERY` | ``(empty)`` | Required configuration value (set before starting). |
| `MAILER_TEMPLATES_MAGIC_LINK` | ``(empty)`` | Required configuration value (set before starting). |
| `MAILER_TEMPLATES_EMAIL_CHANGE` | ``(empty)`` | Required configuration value (set before starting). |
| `MAILER_SUBJECTS_CONFIRMATION` | ``(empty)`` | Required configuration value (set before starting). |
| `MAILER_SUBJECTS_RECOVERY` | ``(empty)`` | Required configuration value (set before starting). |
| `MAILER_SUBJECTS_MAGIC_LINK` | ``(empty)`` | Required configuration value (set before starting). |
| `MAILER_SUBJECTS_EMAIL_CHANGE` | ``(empty)`` | Required configuration value (set before starting). |
| `MAILER_SUBJECTS_INVITE` | ``(empty)`` | Required configuration value (set before starting). |
| `ENABLE_PHONE_SIGNUP` | `true` | Default: `true`. |
| `ENABLE_PHONE_AUTOCONFIRM` | `true` | Default: `true`. |
| `REALTIME_DB_ENC_KEY` | `supabaserealtime` | Default: `supabaserealtime`. |
| `JWT_JWKS` | `{"keys":[]` | Default: `{"keys":[]`. |
| `SERVICE_PASSWORD_64_REALTIME` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `SERVICE_USER_MINIO` | `minio` | Username for minio. |
| `SERVICE_PASSWORD_MINIO` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `STORAGE_TENANT_ID` | `storage-single-tenant` | Default: `storage-single-tenant`. |
| `SERVICE_HEX_32_S3PROTOCOLID` | `generate_random_key:hex\|32` | Auto-generated 32-character hex key. |
| `SERVICE_HEX_64_S3PROTOCOLSECRET` | `generate_random_key:hex\|64` | Auto-generated 64-character hex key. |
| `IMGPROXY_AUTO_WEBP` | `true` | Default: `true`. |
| `FUNCTIONS_MEMORY_LIMIT` | `2g` | Default: `2g`. |
| `FUNCTIONS_VERIFY_JWT` | `false` | Default: `false`. |
| `POOLER_TENANT_ID` | `dev_tenant` | Default: `dev_tenant`. |
| `POOLER_DEFAULT_POOL_SIZE` | `20` | Default: `20`. |
| `POOLER_MAX_CLIENT_CONN` | `100` | Default: `100`. |
| `SERVICE_PASSWORD_SUPAVISORSECRET` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_VAULTENC` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POOLER_DB_POOL_SIZE` | `5` | Default: `5`. |

## Included Files

- `volumes/api/envoy/envoy.yaml`
- `volumes/api/envoy/cds.yaml`
- `volumes/api/envoy/lds.template.yaml`
- `volumes/api/envoy/docker-entrypoint.sh`
- `volumes/db/realtime.sql`
- `volumes/db/_supabase.sql`
- `volumes/db/pooler.sql`
- `volumes/db/webhooks.sql`
- `volumes/db/roles.sql`
- `volumes/db/jwt.sql`
- `volumes/db/logs.sql`
- `volumes/logs/vector.yml`
- `volumes/functions/main/index.ts`
- `volumes/functions/main/memory-pressure.ts`
- `volumes/functions/hello/index.ts`
- `volumes/functions/deno.jsonc`
- `volumes/pooler/pooler.exs`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
