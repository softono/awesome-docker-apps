# Linkding Plus

A self-hosted bookmark manager designed to be minimal, fast, and easy to set up. (Includes feature for archiving websites as HTML snapshots)

- **Documentation**: https://linkding.link/
- **Category**: `RSS`
- **Tags**: rss, feed

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh linkding-plus
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 linkding-plus
   ```

2. **Start the service:**
   ```bash
   cd linkding-plus
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `linkding-plus` | `sissbruecker/linkding:1.47.0-plus` | `127.0.0.1:9090:9090` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_LINKDING` | `admin` | Default username. |
| `SERVICE_PASSWORD_LINKDING` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
