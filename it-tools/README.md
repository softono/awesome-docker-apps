# It Tools

IT Tools is a self-hosted solution for managing various IT tasks.

- **Documentation**: https://github.com/corentinth/it-tools
- **Category**: `devtools`
- **Tags**: it-tools,management,self-hosted

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh it-tools
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 it-tools
   ```

2. **Start the service:**
   ```bash
   cd it-tools
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `it-tools` | `corentinth/it-tools:2024.10.22-7ca5933` | `127.0.0.1:80:80` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
