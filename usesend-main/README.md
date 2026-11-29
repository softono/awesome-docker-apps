# Usesend

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Usesend is an open-source alternative to Resend, Sendgrid, Mailgun and Postmark etc.

- **Documentation**: https://docs.usesend.com/self-hosting/overview
- **Category**: `email`
- **Tags**: resend, mailer, marketing emails, transaction emails, self-hosting, postmark

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir usesend-main && cd usesend-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/usesend-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/usesend-main/.env.example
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
