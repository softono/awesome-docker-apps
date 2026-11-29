# Sftpgo

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

SFTPGo is an event-driven SFTP, FTP/S, HTTP/S and WebDAV server.

- **Documentation**: https://docs.sftpgo.com/2.7/
- **Category**: `storage`
- **Tags**: sftpgo,sftp,ftp,file,webdav

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh sftpgo
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 sftpgo
   ```

2. **Start the service:**
   ```bash
   cd sftpgo
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `sftpgo` | `ghcr.io/drakkan/sftpgo:v2.7-alpine` | `2222:2222` |
| `postgresql` | `postgres:17-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_64_POSTGRES` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `POSTGRES_DATABASE` | `sftpgo-db` | Default: `sftpgo-db`. |
| `PORT_SFTPGO` | `2222` | Default: `2222`. |
| `LOG_LEVEL` | `info` | Default: `info`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
