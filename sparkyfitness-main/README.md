# Sparkyfitness

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

SparkyFitness is a comprehensive fitness tracking and management application designed to help users monitor their nutrition, exercise, and body measurements. It provides tools for daily progress tracking, goal setting, and insightful reports to support a healthy lifestyle.

- **Documentation**: https://codewithcj.github.io/SparkyFitness/
- **Category**: `health`
- **Tags**: sparkyfitness, fitness, health, nutrition, exercise, body measurements

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir sparkyfitness-main && cd sparkyfitness-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/sparkyfitness-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/sparkyfitness-main/.env.example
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
| `sparkyfitness-frontend` | `codewithcj/sparkyfitness:v1.12.1` | `127.0.0.1:80:80` |
| `sparkyfitness-server` | `codewithcj/sparkyfitness_server:v1.12.1` | `-` |
| `sparkyfitness-db` | `postgres:18-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_SPARKYFITNESS_80` | `http://127.0.0.1:80` | Public/local URL for the service. |
| `SPARKY_FITNESS_LOG_LEVEL` | `info` | Default: `info`. |
| `NODE_ENV` | `production` | Default: `production`. |
| `TZ` | `Etc/UTC` | Default: `Etc/UTC`. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SPARKY_FITNESS_DB_NAME` | `sparkyfitness` | Default: `sparkyfitness`. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SPARKY_FITNESS_DB_PORT` | `5432` | Default: `5432`. |
| `SPARKY_FITNESS_APP_DB_USER` | `sparkyapp` | Default: `sparkyapp`. |
| `SERVICE_PASSWORD_64_APPDBPASSWORD` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `SERVICE_PASSWORD_64_SERVERAPIENCRYPTIONKEY` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `SERVICE_PASSWORD_64_BETTERAUTHSECRET` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `ALLOW_PRIVATE_NETWORK_CORS` | `false` | Default: `false`. |
| `SPARKY_FITNESS_EXTRA_TRUSTED_ORIGINS` | ``(empty)`` | Optional configuration value. |
| `SPARKY_FITNESS_DISABLE_SIGNUP` | `false` | Default: `false`. |
| `SPARKY_FITNESS_FORCE_EMAIL_LOGIN` | `true` | Default: `true`. |
| `SPARKY_FITNESS_ADMIN_EMAIL` | `admin@example.com` | Default: `admin@example.com`. |
| `SPARKY_FITNESS_EMAIL_HOST` | `smtp.gmail.com` | Default: `smtp.gmail.com`. |
| `SPARKY_FITNESS_EMAIL_PORT` | `587` | Default: `587`. |
| `SPARKY_FITNESS_EMAIL_SECURE` | `false` | Default: `false`. |
| `SPARKY_FITNESS_EMAIL_USER` | ``(empty)`` | Required configuration value (set before starting). |
| `SPARKY_FITNESS_EMAIL_PASS` | ``(empty)`` | Required configuration value (set before starting). |
| `SPARKY_FITNESS_EMAIL_FROM` | `"Sparky Fitness <noreply@sparkyfitness.com>"` | Default: `"Sparky Fitness <noreply@sparkyfitness.com>"`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
