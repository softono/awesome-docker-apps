# Keycloak With Postgres

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Keycloak is an open-source Identity and Access Management tool.

- **Documentation**: https://www.keycloak.org
- **Category**: `auth`
- **Tags**: keycloak,identity,access,management,iam,authentication,authorization,security,oauth2,openid-connect,sso,single-sign-on,saml,rbac,ldap,jwt,social-login

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir keycloak-with-postgres-main && cd keycloak-with-postgres-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/keycloak-with-postgres-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/keycloak-with-postgres-main/.env.example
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
| `keycloak` | `quay.io/keycloak/keycloak:26.8` | `127.0.0.1:8080:8080` |
| `postgres` | `postgres:16-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TIMEZONE` | `UTC` | Default: `UTC`. |
| `SERVICE_USER_ADMIN` | `admin` | Default username. |
| `SERVICE_PASSWORD_ADMIN` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_USER_DATABASE` | `admin` | Default username. |
| `SERVICE_PASSWORD_64_DATABASE` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `POSTGRESQL_DATABASE` | `keycloak` | Default: `keycloak`. |
| `SERVICE_URL_KEYCLOAK` | `http://127.0.0.1:8080` | Public/local URL for the service. |
| `KC_HTTP_ENABLED` | `true` | Default: `true`. |
| `KC_HEALTH_ENABLED` | `true` | Default: `true`. |
| `KC_PROXY_HEADERS` | `xforwarded` | Default: `xforwarded`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
