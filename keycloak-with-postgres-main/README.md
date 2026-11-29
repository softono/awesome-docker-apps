# Keycloak With Postgres

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Keycloak is an open-source Identity and Access Management tool.

- **Documentation**: https://www.keycloak.org
- **Category**: `auth`
- **Tags**: keycloak,identity,access,management,iam,authentication,authorization,security,oauth2,openid-connect,sso,single-sign-on,saml,rbac,ldap,jwt,social-login

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh keycloak-with-postgres
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 keycloak-with-postgres
   ```

2. **Start the service:**
   ```bash
   cd keycloak-with-postgres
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
