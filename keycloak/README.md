# Keycloak

Keycloak is an open-source Identity and Access Management tool.

- **Documentation**: https://www.keycloak.org
- **Category**: `auth`
- **Tags**: keycloak,identity,access,management,iam,authentication,authorization,security,oauth2,openid-connect,sso,single-sign-on,saml,rbac,ldap,jwt,social-login

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh keycloak
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 keycloak
   ```

2. **Start the service:**
   ```bash
   cd keycloak
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `keycloak` | `quay.io/keycloak/keycloak:26.8` | `127.0.0.1:8080:8080` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TIMEZONE` | `UTC` | Default: `UTC`. |
| `SERVICE_USER_ADMIN` | `admin` | Default username. |
| `SERVICE_PASSWORD_ADMIN` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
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
