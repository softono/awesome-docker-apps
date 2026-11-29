# Engram

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Persistent memory sync server for AI coding agents (MCP).

- **Documentation**: https://github.com/Gentleman-Programming/engram
- **Category**: `ai`
- **Tags**: ai, memory, mcp, agents, self-hosted, postgres

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh engram
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 engram
   ```

2. **Start the service:**
   ```bash
   cd engram
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `engram` | `ghcr.io/gentleman-programming/engram:3.7.2` | `127.0.0.1:8080:8080` |
| `postgresql` | `postgres:18-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `engram-db` | Default: `engram-db`. |
| `SERVICE_BASE64_64_JWTSECRET` | `generate_random_key:base64\|64` | Auto-generated 64-byte base64 secret. |
| `SERVICE_PASSWORD_64_CLOUDTOKEN` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `SERVICE_PASSWORD_64_ADMIN` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `SERVICE_PASSWORD_64_TOKENPEPPER` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `ENGRAM_CLOUD_ALLOWED_PROJECTS` | `*` | Default: `*`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
