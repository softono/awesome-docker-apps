# Macos

Run macOS in a containerized environment.

- **Documentation**: https://github.com/dockur/macos
- **Category**: `productivity`
- **Tags**: macos, virtualization, container, os

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh macos
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 macos
   ```

2. **Start the service:**
   ```bash
   cd macos
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `macos` | `dockurr/macos:3.12` | `127.0.0.1:8006:8006` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
