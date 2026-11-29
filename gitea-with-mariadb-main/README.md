# Gitea With Mariadb

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `mariadb` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Gitea is a self-hosted, lightweight Git service, offering version control, collaboration, and code hosting.

- **Documentation**: https://docs.gitea.com
- **Category**: `git`
- **Tags**: version control, collaboration, code, hosting, lightweight, mariadb

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh gitea-with-mariadb
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 gitea-with-mariadb
   ```

2. **Start the service:**
   ```bash
   cd gitea-with-mariadb
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `gitea` | `gitea/gitea:28.4.0` | `1333342` |
| `mariadb` | `mariadb:11` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `MYSQL_DATABASE` | `gitea` | Default: `gitea`. |
| `SERVICE_USER_MYSQL` | `mysql` | Username for mysql. |
| `SERVICE_PASSWORD_MYSQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_MYSQLROOT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
