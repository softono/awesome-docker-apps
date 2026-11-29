# Passbolt

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `mariadb` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Passbolt Community Edition (CE) API. The JSON API for the open source password manager for teams!

- **Documentation**: https://www.passbolt.com/ce/docker
- **Category**: `auth`
- **Tags**: security, credentials, password-manager, open source

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh passbolt
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 passbolt
   ```

2. **Start the service:**
   ```bash
   cd passbolt
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `passbolt` | `passbolt/passbolt:5.18.0-1-ce` | `127.0.0.1:80:80` |
| `mariadb` | `mariadb:11` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_PASSBOLT` | `http://127.0.0.1:80` | Public/local URL for the service. |
| `SERVICE_USER_PASSBOLT` | `admin` | Default username. |
| `SERVICE_PASSWORD_PASSBOLT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `MYSQL_DB` | `passbolt-db` | Default: `passbolt-db`. |
| `SERVICE_PASSWORD_ROOTMARIADB` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
