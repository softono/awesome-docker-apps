# Usesend

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Usesend is an open-source alternative to Resend, Sendgrid, Mailgun and Postmark etc.

- **Documentation**: https://docs.usesend.com/self-hosting/overview
- **Category**: `email`
- **Tags**: resend, mailer, marketing emails, transaction emails, self-hosting, postmark

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh usesend
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 usesend
   ```

2. **Start the service:**
   ```bash
   cd usesend
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `postgres` | `postgres:16` | `127.0.0.1:3000:3000` |
| `redis` | `redis:7` | `-` |
| `usesend` | `usesend/usesend:v1.10.3` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_DB_POSTGRES` | `usesend` | Default: `usesend`. |
| `SERVICE_URL_USESEND` | `http://127.0.0.1:3000` | Public/local URL for the service. |
| `SERVICE_BASE64_64_NEXTAUTHSECRET` | `generate_random_key:base64\|64` | Auto-generated 64-byte base64 secret. |
| `AWS_ACCESS_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `AWS_SECRET_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `AWS_DEFAULT_REGION` | ``(empty)`` | Required configuration value (set before starting). |
| `GITHUB_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `GITHUB_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `NEXT_PUBLIC_IS_CLOUD` | `false` | Default: `false`. |
| `API_RATE_LIMIT` | `1` | Default: `1`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
