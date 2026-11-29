# Argilla

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Argilla is a collaboration tool for AI engineers and domain experts who need to build high-quality datasets for their projects.

- **Documentation**: https://docs.argilla.io/latest/
- **Category**: `ai`
- **Tags**: workflow, orchestration, data-pipeline, python, argilla, ai, elasticsearch, datasets, data, machine-learning, data-science, nlp

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh argilla
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 argilla
   ```

2. **Start the service:**
   ```bash
   cd argilla
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `argilla` | `argilla/argilla-server:v2.8.0` | `127.0.0.1:6900:6900` |
| `worker` | `argilla/argilla-server:v2.8.0` | `-` |
| `postgres` | `postgres:14` | `-` |
| `redis` | `redis:7` | `-` |
| `elasticsearch` | `docker.elastic.co/elasticsearch/elasticsearch:8.12.2` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `argilla` | Default: `argilla`. |
| `SERVICE_PASSWORD_AUTHSECRET` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `ARGILLA_ENABLE_TELEMETRY` | `0` | Default: `0`. |
| `HF_HUB_DISABLE_TELEMETRY` | `1` | Default: `1`. |
| `REINDEX_DATASETS` | `1` | Default: `1`. |
| `DEFAULT_USER_ENABLED` | `true` | Default: `true`. |
| `ARGILLA_USERNAME` | `argilla` | Default: `argilla`. |
| `SERVICE_PASSWORD_ARGILLA` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_APIKEY` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `WORKSPACE` | `default` | Default: `default`. |
| `BACKGROUND_NUM_WORKERS` | `1` | Default: `1`. |
| `NODE_NAME` | `elasticsearch` | Default: `elasticsearch`. |
| `CLUSTER_NAME` | `es-argilla-local` | Default: `es-argilla-local`. |
| `DISCOVERY_TYPE` | `single-node` | Default: `single-node`. |
| `ES_JAVA_OPTS` | `"-Xms512m -Xmx512m"` | Default: `"-Xms512m -Xmx512m"`. |
| `CLUSTER_ROUTING_ALLOCATION_DISK_THRESHOLD_ENABLED` | `false` | Default: `false`. |
| `XPACK_SECURITY_ENABLED` | `false` | Default: `false`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
