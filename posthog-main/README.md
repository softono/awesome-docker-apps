# Posthog

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

The single platform to analyze, test, observe, and deploy new features

- **Documentation**: https://posthog.com
- **Category**: `analytics`
- **Tags**: analytics, product, open-source, self-hosted, ab-testing, event-tracking

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh posthog
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 posthog
   ```

2. **Start the service:**
   ```bash
   cd posthog
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `db` | `postgres:12-alpine` | `-` |
| `redis` | `redis:6.2.7-alpine` | `-` |
| `clickhouse` | `clickhouse/clickhouse-server:23.11.2.11-alpine` | `-` |
| `zookeeper` | `zookeeper:3.7.0` | `-` |
| `kafka` | `ghcr.io/posthog/kafka-container:v2.8.2` | `-` |
| `object_storage` | `pgsty/silo:RELEASE.2026-10-15T00-00-00Z` | `-` |
| `maildev` | `maildev/maildev:2.0.5` | `-` |
| `flower` | `mher/flower:2.0.0` | `-` |
| `web` | `posthog/posthog:latest` | `127.0.0.1:8000:8000` |
| `worker` | `posthog/posthog:latest` | `-` |
| `plugins` | `posthog/posthog:latest` | `-` |
| `elasticsearch` | `elasticsearch:7.16.2` | `-` |
| `temporal` | `temporalio/auto-setup:1.20.0` | `-` |
| `temporal-admin-tools` | `temporalio/admin-tools:1.20.0` | `-` |
| `temporal-ui` | `temporalio/ui:2.10.3` | `-` |
| `temporal-django-worker` | `posthog/posthog:latest` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_ENCRYPTION_SALT_KEYS` | `00beef0000beef0000beef0000beef00` | Default: `00beef0000beef0000beef0000beef00`. |

## Included Files

- `idl/events_dead_letter_queue.json`
- `idl/events_json.json`
- `idl/groups.json`
- `idl/idl.md`
- `idl/person.json`
- `idl/person_distinct_id.json`
- `idl/person_distinct_id2.json`
- `idl/plugin_log_entries.json`
- `docker/clickhouse/docker-entrypoint-initdb.d/init-db.sh`
- `docker/clickhouse/config.xml`
- `docker/clickhouse/users.xml`
- `compose/start`
- `compose/wait`
- `docker/temporal/dynamicconfig/development-sql.yaml`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
