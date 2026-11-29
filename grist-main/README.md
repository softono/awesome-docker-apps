# Grist

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Grist is a modern relational spreadsheet. It combines the flexibility of a spreadsheet with the robustness of a database.

- **Documentation**: https://support.getgrist.com/
- **Category**: `productivity`
- **Tags**: lowcode, nocode, spreadsheet, database, relational

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir grist-main && cd grist-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/grist-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/grist-main/.env.example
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
| `grist` | `gristlabs/grist:1.7.22` | `127.0.0.1:8484:8484` |
| `postgres` | `postgres:16` | `-` |
| `redis` | `redis:7` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_GRIST` | `http://127.0.0.1:8484` | Public/local URL for the service. |
| `SERVICE_FQDN_GRIST` | `localhost` | Domain/hostname for the service. |
| `TZ` | `UTC` | Default: `UTC`. |
| `SUPPORT_ANON` | `false` | Default: `false`. |
| `FORCE_LOGIN` | `true` | Default: `true`. |
| `COOKIE_MAX_AGE` | `86400000` | Default: `86400000`. |
| `PAGE_TITLE_SUFFIX` | ` - Suffix` | Default: ` - Suffix`. |
| `HIDE_UI_ELEMENTS` | `billing,sendToDrive,supportGrist,multiAccounts,tutorials` | Default: `billing,sendToDrive,supportGrist,multiAccounts,tutorials`. |
| `UI_FEATURES` | `helpCenter,billing,templates,createSite,multiSite,sendToDrive,tutorials,supportGrist` | Default: `helpCenter,billing,templates,createSite,multiSite,sendToDrive,tutorials,supportGrist`. |
| `DEFAULT_EMAIL` | `?` | Default: `?`. |
| `ORG_IN_PATH` | `true` | Default: `true`. |
| `OIDC_IDP_SCOPES` | `openid profile email` | Default: `openid profile email`. |
| `OIDC_IDP_SKIP_END_SESSION_ENDPOINT` | `false` | Default: `false`. |
| `OIDC_IDP_ISSUER` | ``(empty)`` | Required configuration value (set before starting). |
| `OIDC_IDP_CLIENT_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `OIDC_IDP_CLIENT_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_REALBASE64_128` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |
| `HOME_INCLUDE_STATIC` | `true` | Default: `true`. |
| `SANDBOX_FLAVOR` | `gvisor` | Default: `gvisor`. |
| `ALLOWED_WEBHOOK_DOMAINS` | ``(empty)`` | Required configuration value (set before starting). |
| `COMMENTS` | `true` | Default: `true`. |
| `TYPEORM_TYPE` | `postgres` | Default: `postgres`. |
| `POSTGRES_DATABASE` | `grist-db` | Default: `grist-db`. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `TYPEORM_HOST` | `postgres` | Default: `postgres`. |
| `TYPEORM_PORT` | `5432` | Default: `5432`. |
| `TYPEORM_LOGGING` | `false` | Default: `false`. |
| `REDIS_URL` | `redis://redis:6379` | Default: `redis://redis:6379`. |
| `FREE_COACHING_CALL_URL` | ``(empty)`` | Required configuration value (set before starting). |
| `CONTACT_SUPPORT_URL` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
