# Nitropage With Postgresql

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Nitropage is an extensible, visual website builder, offering a growing library of versatile building blocks, focal-point image cropping and sovereign font management.

- **Documentation**: https://nitropage.org
- **Category**: `cms`
- **Tags**: nitropage, builder, editor, wysiwyg, cms, content, management

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh nitropage-with-postgresql
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 nitropage-with-postgresql
   ```

2. **Start the service:**
   ```bash
   cd nitropage-with-postgresql
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `nitropage` | `nitropage/nitropage:0.70.3` | `127.0.0.1:3000:3000` |
| `postgresql` | `postgres:16-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_BASE64_SALT` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |
| `SERVICE_PASSWORD_64_SESSION` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `SERVICE_USER_POSTGRESQL` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRESQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRESQL_DATABASE` | `nitropage` | Default: `nitropage`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
