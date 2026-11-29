# Postiz

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Open source social media scheduling tool.

- **Documentation**: https://docs.postiz.com
- **Category**: `analytics`
- **Tags**: post everywhere, social media, planning

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir postiz-main && cd postiz-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/postiz-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/postiz-main/.env.example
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
| `postiz` | `ghcr.io/gitroomhq/postiz-app:v2.26.0` | `127.0.0.1:5000:5000` |
| `postgres` | `postgres:17-alpine` | `-` |
| `temporal` | `temporalio/auto-setup:1.28.1` | `-` |
| `temporal-elasticsearch` | `elasticsearch:7.17.27` | `-` |
| `redis` | `redis:7.2` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_POSTIZ` | `http://127.0.0.1:5000` | Public/local URL for the service. |
| `SERVICE_PASSWORD_JWTSECRET` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_POSTGRESQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRESQL_DATABASE` | `postiz-db` | Default: `postiz-db`. |
| `SERVICE_PASSWORD_REDIS` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `DISABLE_REGISTRATION` | `false` | Default: `false`. |
| `CLOUDFLARE_ACCOUNT_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `CLOUDFLARE_ACCESS_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `CLOUDFLARE_SECRET_ACCESS_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `CLOUDFLARE_BUCKETNAME` | ``(empty)`` | Required configuration value (set before starting). |
| `CLOUDFLARE_BUCKET_URL` | ``(empty)`` | Required configuration value (set before starting). |
| `CLOUDFLARE_REGION` | ``(empty)`` | Required configuration value (set before starting). |
| `STORAGE_PROVIDER` | `local` | Default: `local`. |
| `UPLOAD_DIRECTORY` | `/uploads` | Default: `/uploads`. |
| `NEXT_PUBLIC_UPLOAD_DIRECTORY` | `/uploads` | Default: `/uploads`. |
| `NEXT_PUBLIC_UPLOAD_STATIC_DIRECTORY` | ``(empty)`` | Required configuration value (set before starting). |
| `RESEND_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `EMAIL_FROM_ADDRESS` | ``(empty)`` | Required configuration value (set before starting). |
| `EMAIL_FROM_NAME` | ``(empty)`` | Required configuration value (set before starting). |
| `EMAIL_PROVIDER` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_X_API` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_X_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_LINKEDIN_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_LINKEDIN_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_REDDIT_API` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_REDDIT_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_GITHUB_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_GITHUB_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_THREADS_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_THREADS_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_FACEBOOK_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_FACEBOOK_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_YOUTUBE_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_YOUTUBE_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_TIKTOK_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_TIKTOK_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_PINTEREST_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_PINTEREST_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_DRIBBLE_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_DRIBBLE_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_DISCORD_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_DISCORD_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_DISCORD_TOKEN` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_SLACK_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_SLACK_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `SLACK_SIGNING_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_MASTODON_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_MASTODON_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `INSTAGRAM_APP_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `INSTAGRAM_APP_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_BEEHIIVE_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_BEEHIIVE_PUBID` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_OPENAI_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `NEXT_PUBLIC_DISCORD_SUPPORT` | ``(empty)`` | Required configuration value (set before starting). |
| `NEXT_PUBLIC_POLOTNO` | ``(empty)`` | Required configuration value (set before starting). |
| `NX_ADD_PLUGINS` | `false` | Default: `false`. |
| `NOT_SECURED` | `false` | Default: `false`. |
| `FEE_AMOUNT` | `0.05` | Default: `0.05`. |
| `STRIPE_PUBLISHABLE_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `STRIPE_SECRET_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `STRIPE_SIGNING_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `STRIPE_SIGNING_KEY_CONNECT` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
