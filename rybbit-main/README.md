# Rybbit

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Open-source, privacy-first web analytics.

- **Documentation**: https://rybbit.io/docs
- **Category**: `analytics`
- **Tags**: analytics, web, privacy, self-hosted, clickhouse, postgres

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh rybbit
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 rybbit
   ```

2. **Start the service:**
   ```bash
   cd rybbit
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `rybbit_backend` | `ghcr.io/rybbit-io/rybbit-backend:v2.9.2` | `127.0.0.1:3002:3002` |
| `rybbit` | `ghcr.io/rybbit-io/rybbit-client:v2.9.2` | `-` |
| `rybbit_postgres` | `postgres:17.4` | `-` |
| `rybbit_redis` | `redis:8.6.4-alpine` | `-` |
| `rybbit_clickhouse` | `clickhouse/clickhouse-server:26.3.17.4` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_RYBBIT` | `http://127.0.0.1:3002` | Public/local URL for the service. |
| `SERVICE_PASSWORD_CLICKHOUSE` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_BASE64_64_BACKEND` | `generate_random_key:base64\|64` | Auto-generated 64-byte base64 secret. |
| `DISABLE_SIGNUP` | `false` | Default: `false`. |
| `DISABLE_TELEMETRY` | `true` | Default: `true`. |
| `CLICKHOUSE_USER` | `default` | Default: `default`. |
| `CLICKHOUSE_DB` | `analytics` | Default: `analytics`. |
| `SERVICE_PASSWORD_REDIS` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `analytics` | Default: `analytics`. |
| `POSTGRES_USER` | `frog` | Default: `frog`. |

## Included Files

- `clickhouse_config/logging_rules.xml`
- `clickhouse_config/network.xml`
- `clickhouse_config/resource_limits.xml`
- `clickhouse_config/user_settings.xml`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
