# Dashy

A self-hostable personal dashboard built for you. Includes status-checking, widgets, themes, icon packs, a UI editor and tons more!

- **Documentation**: https://dashy.to/docs
- **Category**: `productivity`
- **Tags**: dashboard, personal, self-hostable

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh dashy
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 dashy
   ```

2. **Start the service:**
   ```bash
   cd dashy
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `dashy` | `lissy93/dashy:4.9.18` | `127.0.0.1:8080:8080` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TIMEZONE` | `UTC` | Default: `UTC`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
