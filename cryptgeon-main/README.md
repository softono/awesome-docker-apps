# Cryptgeon

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first.

Secure note / file sharing service inspired by PrivNote.

- **Documentation**: https://github.com/cupcakearmy/cryptgeon
- **Category**: `security`
- **Tags**: cryptgeon, secure, note, sharing, privnote, file, sharing

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh cryptgeon
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 cryptgeon
   ```

2. **Start the service:**
   ```bash
   cd cryptgeon
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `app` | `cupcakearmy/cryptgeon:2.9.3` | `127.0.0.1:8000:8000` |
| `redis` | `redis:7-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SIZE_LIMIT` | `4 MiB` | Default: `4 MiB`. |
| `MAX_VIEWS` | `100` | Default: `100`. |
| `MAX_EXPIRATION` | `360` | Default: `360`. |
| `ALLOW_ADVANCED` | `true` | Default: `true`. |
| `ALLOW_FILES` | `true` | Default: `true`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
