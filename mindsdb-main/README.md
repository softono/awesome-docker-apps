# Mindsdb

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

MindsDB is the platform for building AI from enterprise data, enabling smarter organizations.

- **Documentation**: https://docs.mindsdb.com/what-is-mindsdb
- **Category**: `ai`
- **Tags**: mysql, postgresdb, machine-learning, ai

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh mindsdb
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 mindsdb
   ```

2. **Start the service:**
   ```bash
   cd mindsdb
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `mindsdb` | `mindsdb/mindsdb:v26.1.0` | `127.0.0.1:47334:47334` |
| `postgresql` | `postgres:16-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `FLASK_DEBUG` | `1` | Default: `1`. |
| `OPENAI_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `LANGFUSE_HOST` | ``(empty)`` | Required configuration value (set before starting). |
| `LANGFUSE_PUBLIC_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `LANGFUSE_SECRET_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `LANGFUSE_RELEASE` | `local` | Default: `local`. |
| `LANGFUSE_DEBUG` | `False` | Default: `False`. |
| `LANGFUSE_TIMEOUT` | `10` | Default: `10`. |
| `LANGFUSE_SAMPLE_RATE` | `1.0` | Default: `1.0`. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `mindsdb-db` | Default: `mindsdb-db`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
