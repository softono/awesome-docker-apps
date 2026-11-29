# Openobserve

Cloud-native observability platform for logs, metrics, traces, RUM, errors and session replays — a 140x cheaper alternative to Elasticsearch, Splunk and Datadog.

- **Documentation**: https://openobserve.ai/docs/
- **Category**: `monitoring`
- **Tags**: logs, metrics, traces, observability, monitoring, opentelemetry, otel, elasticsearch, splunk, datadog

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir openobserve && cd openobserve
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/openobserve/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/openobserve/.env.example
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
| `openobserve` | `public.ecr.aws/zinclabs/openobserve:v1.1.2` | `127.0.0.1:5080:5080` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `ZO_ROOT_USER_EMAIL` | `root@example.com` | Default: `root@example.com`. |
| `SERVICE_PASSWORDWITHSYMBOLS_OPENOBSERVE` | ``(empty)`` | Required configuration value (set before starting). |
| `ZO_TELEMETRY` | `false` | Default: `false`. |
| `ZO_COOKIE_SECURE_ONLY` | `true` | Default: `true`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
