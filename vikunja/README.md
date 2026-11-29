# Vikunja

The open-source, self-hostable to-do app. Organize everything, on all platforms.

- **Documentation**: https://vikunja.io
- **Category**: `productivity`
- **Tags**: productivity,todo

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh vikunja
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 vikunja
   ```

2. **Start the service:**
   ```bash
   cd vikunja
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `vikunja` | `vikunja/vikunja:2.8.0` | `127.0.0.1:3456:3456` |
| `init` | `busybox:1.38.0` | `-` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
