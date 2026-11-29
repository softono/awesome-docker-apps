# Paperless

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first.

Paperless-ngx is a community-supported open-source document management system that transforms your physical documents into a searchable online archive so you can keep, well, less paper.

- **Documentation**: https://docs.paperless-ngx.com/configuration/
- **Category**: `productivity`

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh paperless
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 paperless
   ```

2. **Start the service:**
   ```bash
   cd paperless
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `redis` | `valkey/valkey:9-alpine` | `127.0.0.1:8000:8000` |
| `paperless` | `paperlessngx/paperless-ngx:3.4.2` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_PASSWORD_PAPERLESS` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_USER_PAPERLESS` | `admin` | Default username. |
| `SERVICE_REALBASE64_64_PAPERLESS` | `generate_random_key:base64\|64` | Auto-generated 64-byte base64 secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
