# Firefox

Fast, private, and self-hosted secure browser for browsing without limits.

- **Documentation**: https://github.com/jlesage/docker-firefox
- **Category**: `productivity`
- **Tags**: browser, web, privacy

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh firefox
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 firefox
   ```

2. **Start the service:**
   ```bash
   cd firefox
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `firefox` | `jlesage/firefox:v26.09.1` | `127.0.0.1:5800:5800` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
