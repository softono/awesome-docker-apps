# Onetimesecret

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first.

Share sensitive information securely with self-destructing links that are only viewable once.

- **Documentation**: https://docs.onetimesecret.com
- **Category**: `security`
- **Tags**: auth,password,secret,secure

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh onetimesecret
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 onetimesecret
   ```

2. **Start the service:**
   ```bash
   cd onetimesecret
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `onetimesecret` | `onetimesecret/onetimesecret:v0.26.19` | `127.0.0.1:3000:3000` |
| `redis` | `redis:8-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `AUTH_AUTOVERIFY` | `true` | Default: `true`. |
| `AUTH_SIGNUP` | `true` | Default: `true`. |
| `COLONEL` | `admin@example.com` | Default: `admin@example.com`. |
| `HOST` | `localhost` | Default: `localhost`. |
| `SERVICE_PASSWORD_REDIS` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_ONETIMESECRET` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SSL` | `false` | Default: `false`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
