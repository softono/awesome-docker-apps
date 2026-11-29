# Redlib

An alternative private front-end to Reddit, with its origins in Libreddit.

- **Documentation**: https://github.com/redlib-org/redlib
- **Category**: `productivity`
- **Tags**: frontend, feed

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir redlib && cd redlib
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/redlib/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/redlib/.env.example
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
| `redlib` | `quay.io/redlib/redlib:latest` | `127.0.0.1:8080:8080` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `REDLIB_SFW_ONLY` | `off` | Default: `off`. |
| `REDLIB_BANNER` | `""` | Default: `""`. |
| `REDLIB_ROBOTS_DISABLE_INDEXING` | `off` | Default: `off`. |
| `REDLIB_DEFAULT_FRONT_PAGE` | `worldnews` | Default: `worldnews`. |
| `REDLIB_PUSHSHIFT_FRONTEND` | `undelete.pullpush.io` | Default: `undelete.pullpush.io`. |
| `REDLIB_DEFAULT_LAYOUT` | `card` | Default: `card`. |
| `REDLIB_DEFAULT_WIDE` | `off` | Default: `off`. |
| `REDLIB_DEFAULT_POST_SORT` | `hot` | Default: `hot`. |
| `REDLIB_DEFAULT_COMMENT_SORT` | `confidence` | Default: `confidence`. |
| `REDLIB_DEFAULT_BLUR_SPOILER` | `off` | Default: `off`. |
| `REDLIB_DEFAULT_SHOW_NSFW` | `off` | Default: `off`. |
| `REDLIB_DEFAULT_BLUR_NSFW` | `off` | Default: `off`. |
| `REDLIB_DEFAULT_USE_HLS` | `off` | Default: `off`. |
| `REDLIB_DEFAULT_HIDE_HLS_NOTIFICATION` | `off` | Default: `off`. |
| `REDLIB_DEFAULT_AUTOPLAY_VIDEOS` | `off` | Default: `off`. |
| `REDLIB_DEFAULT_SUBSCRIPTIONS` | `""` | Default: `""`. |
| `REDLIB_DEFAULT_HIDE_AWARDS` | `off` | Default: `off`. |
| `REDLIB_DEFAULT_HIDE_SIDEBAR_AND_SUMMARY` | `off` | Default: `off`. |
| `REDLIB_DEFAULT_DISABLE_VISIT_REDDIT_CONFIRMATION` | `off` | Default: `off`. |
| `REDLIB_DEFAULT_HIDE_SCORE` | `off` | Default: `off`. |
| `REDLIB_DEFAULT_FIXED_NAVBAR` | `on` | Default: `on`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
