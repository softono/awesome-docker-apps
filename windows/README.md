# Windows

Run Windows in a containerized environment.

- **Documentation**: https://github.com/dockur/windows
- **Category**: `productivity`
- **Tags**: windows, virtualization, container, os

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh windows
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 windows
   ```

2. **Start the service:**
   ```bash
   cd windows
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `windows` | `dockurr/windows:6.06` | `127.0.0.1:8006:8006` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
