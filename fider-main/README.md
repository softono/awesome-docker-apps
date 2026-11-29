# Fider

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Fider is a feedback platform for collecting and managing user feedback.

- **Documentation**: https://fider.io
- **Category**: `productivity`
- **Tags**: feedback, user-feedback

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh fider
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 fider
   ```

2. **Start the service:**
   ```bash
   cd fider
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `fider` | `getfider/fider:v0.40.0` | `127.0.0.1:3000:3000` |
| `database` | `postgres:17` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `EMAIL_NOREPLY` | `noreply@example.com` | Default: `noreply@example.com`. |
| `EMAIL_SMTP_HOST` | `smtp.mailgun.com` | Default: `smtp.mailgun.com`. |
| `EMAIL_SMTP_PORT` | `587` | Default: `587`. |
| `EMAIL_SMTP_USERNAME` | `postmaster@mailgun.com` | Default: `postmaster@mailgun.com`. |
| `POSTGRES_DB` | `fider` | Default: `fider`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
