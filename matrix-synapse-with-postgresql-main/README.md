# Matrix Synapse With Postgresql

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Chat securely with your family, friends, community, or build great apps with Matrix!

- **Documentation**: https://element-hq.github.io/synapse/latest/welcome_and_overview.html
- **Category**: `messaging`
- **Tags**: chat, slack, discord, voip, video, call, matrix, synapse, postgresql

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh matrix-synapse-with-postgresql
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 matrix-synapse-with-postgresql
   ```

2. **Start the service:**
   ```bash
   cd matrix-synapse-with-postgresql
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `synapse` | `matrixdotorg/synapse:v1.165.0` | `127.0.0.1:8008:8008` |
| `postgres` | `postgres:16-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SYNAPSE_SERVER_NAME` | ``(empty)`` | Required configuration value (set before starting). |
| `SYNAPSE_REPORT_STATS` | `no` | Default: `no`. |
| `ENABLE_REGISTRATION` | `false` | Default: `false`. |
| `SERVICE_USER_ADMIN` | `admin` | Default username. |
| `SERVICE_PASSWORD_ADMIN` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_USER_POSTGRESQL` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRESQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `synapse-db` | Default: `synapse-db`. |
| `SERVICE_URL_SYNAPSE` | `http://127.0.0.1:8008` | Public/local URL for the service. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
