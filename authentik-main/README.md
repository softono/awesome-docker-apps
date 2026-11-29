# Authentik

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

An open-source Identity Provider, focused on flexibility and versatility.

- **Documentation**: https://docs.goauthentik.io/docs/installation/docker-compose
- **Category**: `auth`
- **Tags**: identity,login,user,oauth,openid,oidc,authentication,saml,auth0,okta

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh authentik
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 authentik
   ```

2. **Start the service:**
   ```bash
   cd authentik
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `authentik-server` | `ghcr.io/goauthentik/server:${AUTHENTIK_TAG:-2026.8.5}` | `127.0.0.1:9000:9000` |
| `authentik-worker` | `ghcr.io/goauthentik/server:${AUTHENTIK_TAG:-2026.8.5}` | `-` |
| `postgresql` | `postgres:16-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `AUTHENTIK_TAG` | `2026.8.5` | Default: `2026.8.5`. |
| `POSTGRES_HOST` | `postgresql` | Default: `postgresql`. |
| `SERVICE_USER_POSTGRESQL` | `postgres` | Username for postgres. |
| `POSTGRES_DB` | `authentik` | Default: `authentik`. |
| `SERVICE_PASSWORD_POSTGRESQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_64_AUTHENTIKSERVER` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `AUTHENTIK_ERROR_REPORTING__ENABLED` | `true` | Default: `true`. |
| `AUTHENTIK_EMAIL__HOST` | ``(empty)`` | Required configuration value (set before starting). |
| `AUTHENTIK_EMAIL__PORT` | ``(empty)`` | Required configuration value (set before starting). |
| `AUTHENTIK_EMAIL__USERNAME` | ``(empty)`` | Required configuration value (set before starting). |
| `AUTHENTIK_EMAIL__PASSWORD` | ``(empty)`` | Required configuration value (set before starting). |
| `AUTHENTIK_EMAIL__USE_TLS` | ``(empty)`` | Required configuration value (set before starting). |
| `AUTHENTIK_EMAIL__USE_SSL` | ``(empty)`` | Required configuration value (set before starting). |
| `AUTHENTIK_EMAIL__TIMEOUT` | ``(empty)`` | Required configuration value (set before starting). |
| `AUTHENTIK_EMAIL__FROM` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
