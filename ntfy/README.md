# Ntfy

ntfy is a simple HTTP-based pub-sub notification service. It allows you to send notifications to your phone or desktop via scripts from any computer, and/or using a REST API.

- **Documentation**: https://docs.ntfy.sh/
- **Category**: `messaging`
- **Tags**: ntfy, notification, push notification, pub-sub, notify

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir ntfy && cd ntfy
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/ntfy/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/ntfy/.env.example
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
| `ntfy` | `binwiederhier/ntfy:v2.38.0` | `127.0.0.1:80:80` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_NTFY` | `http://127.0.0.1:80` | Public/local URL for the service. |
| `TZ` | `UTC` | Default: `UTC`. |
| `NTFY_BEHIND_PROXY` | `true` | Default: `true`. |
| `UPSTREAM_BASE_URL` | `https://ntfy.sh` | Default: `https://ntfy.sh`. |
| `NTFY_ENABLE_SIGNUP` | `true` | Default: `true`. |
| `NTFY_ENABLE_LOGIN` | `true` | Default: `true`. |
| `NTFY_CACHE_DURATION` | `24h` | Default: `24h`. |
| `NTFY_ATTACHMENT_TOTAL_SIZE_LIMIT` | `1G` | Default: `1G`. |
| `NTFY_ATTACHMENT_FILE_SIZE_LIMIT` | `10M` | Default: `10M`. |
| `NTFY_ATTACHMENT_EXPIRY_DURATION` | `24h` | Default: `24h`. |
| `NTFY_SMTP_SENDER_ADDR` | `smtp.your-domain.de` | Default: `smtp.your-domain.de`. |
| `NTFY_SMTP_SENDER_USER` | `no-reply@de` | Default: `no-reply@de`. |
| `NTFY_SMTP_SENDER_PASS` | `password` | Default: `password`. |
| `NTFY_SMTP_SENDER_FROM` | `no-reply@de` | Default: `no-reply@de`. |
| `NTFY_KEEPALIVE_INTERVAL` | `5m` | Default: `5m`. |
| `NTFY_MANAGER_INTERVAL` | `5m` | Default: `5m`. |
| `NTFY_VISITOR_MESSAGE_DAILY_LIMIT` | `100` | Default: `100`. |
| `NTFY_VISITOR_ATTACHMENT_DAILY_BANDWIDTH_LIMIT` | `1G` | Default: `1G`. |
| `UPSTREAM_ACCESS_TOKEN` | ``(empty)`` | Required configuration value (set before starting). |
| `NTFY_AUTH_DEFAULT_ACCESS` | `read-write` | Default: `read-write`. |
| `NTFY_WEB_PUSH_PUBLIC_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `NTFY_WEB_PUSH_PRIVATE_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `NTFY_WEB_PUSH_EMAIL_ADDRESS` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
