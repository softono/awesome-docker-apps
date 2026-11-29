# Vaultwarden

Vaultwarden is a password manager that allows you to securely store and manage your passwords.

- **Documentation**: https://github.com/dani-garcia/vaultwarden
- **Category**: `auth`
- **Tags**: password manager, security

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh vaultwarden
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 vaultwarden
   ```

2. **Start the service:**
   ```bash
   cd vaultwarden
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `vaultwarden` | `vaultwarden/server:1.37.5` | `127.0.0.1:80:80` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_VAULTWARDEN` | `http://127.0.0.1:80` | Public/local URL for the service. |
| `VAULTWARDEN_DB_URL` | `sqlite:///data/db.sqlite3` | Default: `sqlite:///data/db.sqlite3`. |
| `SIGNUP_ALLOWED` | `true` | Default: `true`. |
| `SERVICE_PASSWORD_64_ADMIN` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `PUSH_ENABLED` | `false` | Default: `false`. |
| `PUSH_SERVICE_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `PUSH_SERVICE_KEY` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
