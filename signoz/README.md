# Signoz

An observability platform native to OpenTelemetry with logs, traces and metrics.

- **Documentation**: https://signoz.io/docs/introduction/
- **Category**: `monitoring`
- **Tags**: telemetry, server, applications, interface, logs, monitoring, traces, metrics

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir signoz && cd signoz
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/signoz/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/signoz/.env.example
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
| `init-clickhouse` | `clickhouse/clickhouse-server:25.12.5-alpine` | `127.0.0.1:8080:8080` |
| `zookeeper` | `signoz/zookeeper:3.9.3` | `-` |
| `clickhouse` | `clickhouse/clickhouse-server:25.12.5-alpine` | `-` |
| `signoz` | `signoz/signoz:v0.150.0` | `-` |
| `telemetrystore-migrator` | `signoz/signoz-otel-collector:v0.144.15` | `-` |
| `otel-collector` | `signoz/signoz-otel-collector:v0.144.15` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `ZOO_ALLOW_ANONYMOUS_LOGIN` | `yes` | Default: `yes`. |
| `ZOO_AUTOPURGE_INTERVAL` | `1` | Default: `1`. |
| `ZOO_ENABLE_PROMETHEUS_METRICS` | `yes` | Default: `yes`. |
| `ZOO_PROMETHEUS_METRICS_PORT_NUMBER` | `9141` | Default: `9141`. |
| `SERVICE_REALBASE64_JWTSECRET` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |
| `SIGNOZ_STATSREPORTER_ENABLED` | `true` | Default: `true`. |
| `SIGNOZ_EMAILING_ENABLED` | `false` | Default: `false`. |
| `SIGNOZ_EMAILING_SMTP_ADDRESS` | ``(empty)`` | Required configuration value (set before starting). |
| `SIGNOZ_EMAILING_SMTP_FROM` | ``(empty)`` | Required configuration value (set before starting). |
| `SIGNOZ_EMAILING_SMTP_AUTH_USERNAME` | ``(empty)`` | Required configuration value (set before starting). |
| `SIGNOZ_EMAILING_SMTP_AUTH_PASSWORD` | ``(empty)`` | Required configuration value (set before starting). |
| `SIGNOZ_ALERTMANAGER_SIGNOZ_GLOBAL_SMTP__AUTH__PASSWORD` | ``(empty)`` | Required configuration value (set before starting). |
| `SIGNOZ_ALERTMANAGER_SIGNOZ_GLOBAL_SMTP__AUTH__USERNAME` | ``(empty)`` | Required configuration value (set before starting). |
| `SIGNOZ_ALERTMANAGER_SIGNOZ_GLOBAL_SMTP__FROM` | ``(empty)`` | Required configuration value (set before starting). |
| `SIGNOZ_ALERTMANAGER_SIGNOZ_GLOBAL_SMTP__SMARTHOST` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_PASSWORD_64_OTELAUTH` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |

## Included Files

- `clickhouse/custom-function.xml`
- `clickhouse/cluster.xml`
- `clickhouse/system-logs.xml`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
