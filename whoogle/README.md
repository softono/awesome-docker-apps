# Whoogle

Whoogle is a self-hosted, privacy-focused search engine front-end for accessing Google search results without tracking and data collection.

- **Documentation**: https://github.com/benbusby/whoogle-search?tab=readme-ov-file
- **Category**: `search`
- **Tags**: privacy, search engine

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh whoogle
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 whoogle
   ```

2. **Start the service:**
   ```bash
   cd whoogle
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `whoogle` | `benbusby/whoogle-search:1.2.4` | `127.0.0.1:5000:5000` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
