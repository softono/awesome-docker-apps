# Huly

Open Source All-in-One Project Management Platform

- **Documentation**: https://github.com/hcengineering/huly-selfhost
- **Category**: `cms`
- **Tags**: linear,jira,slack,project,management,notion,motion

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh huly
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 huly
   ```

2. **Start the service:**
   ```bash
   cd huly
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `nginx` | `nginx:1.21.3` | `127.0.0.1:80:80` |
| `cockroach` | `cockroachdb/cockroach:v24.2.10` | `-` |
| `redpanda` | `docker.redpanda.com/redpandadata/redpanda:v24.3.6` | `-` |
| `minio` | `pgsty/silo:RELEASE.2026-10-15T00-00-00Z` | `-` |
| `elastic` | `elasticsearch:7.14.2` | `-` |
| `rekoni` | `hardcoreeng/rekoni-service:v0.7.426` | `-` |
| `transactor` | `hardcoreeng/transactor:v0.7.426` | `-` |
| `collaborator` | `hardcoreeng/collaborator:v0.7.426` | `-` |
| `account` | `hardcoreeng/account:v0.7.426` | `-` |
| `workspace` | `hardcoreeng/workspace:v0.7.426` | `-` |
| `front` | `hardcoreeng/front:v0.7.426` | `-` |
| `fulltext` | `hardcoreeng/fulltext:v0.7.426` | `-` |
| `stats` | `hardcoreeng/stats:v0.7.426` | `-` |
| `kvs` | `hardcoreeng/hulykvs:v0.7.426` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `CR_DATABASE` | `huly` | Default: `huly`. |
| `CR_USERNAME` | `huly` | Default: `huly`. |
| `SERVICE_PASSWORD_COCKROACH` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_USER_REDPANDA` | `admin` | Default username. |
| `SERVICE_PASSWORD_REDPANDA` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_USER_MINIO` | `minio` | Username for minio. |
| `SERVICE_PASSWORD_MINIO` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_SECRET` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_URL_HULY` | `http://127.0.0.1:80` | Public/local URL for the service. |
| `LAST_NAME_FIRST` | `true` | Default: `true`. |
| `SERVICE_FQDN_HULY` | `localhost` | Domain/hostname for the service. |
| `TITLE` | `Huly Self Hosted` | Default: `Huly Self Hosted`. |
| `DEFAULT_LANGUAGE` | `en` | Default: `en`. |

## Included Files

- `nginx/default.conf`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
