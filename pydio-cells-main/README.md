# Pydio Cells

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `mariadb` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

High-performance large file sharing, native no-code automation, and a collaboration-centric architecture that simplifies access control without compromising security or compliance.

- **Documentation**: https://docs.pydio.com/
- **Category**: `storage`
- **Tags**: storage

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh pydio-cells
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 pydio-cells
   ```

2. **Start the service:**
   ```bash
   cd pydio-cells
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `cells` | `pydio/cells:5.1` | `127.0.0.1:8080:8080` |
| `mariadb` | `mariadb:11` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_CELLS` | `http://127.0.0.1:8080` | Public/local URL for the service. |
| `SERVICE_PASSWORD_MYSQLROOT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `MYSQL_DATABASE` | `cells` | Default: `cells`. |
| `SERVICE_USER_MYSQL` | `mysql` | Username for mysql. |
| `SERVICE_PASSWORD_MYSQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
