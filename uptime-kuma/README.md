# Uptime Kuma

Uptime Kuma is a monitoring tool for tracking the status and performance of your applications in real-time.

- **Documentation**: https://github.com/louislam/uptime-kuma?tab=readme-ov-file
- **Category**: `monitoring`
- **Tags**: monitoring, status, performance, web, services, applications, real-time

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh uptime-kuma
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 uptime-kuma
   ```

2. **Start the service:**
   ```bash
   cd uptime-kuma
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `uptime-kuma` | `louislam/uptime-kuma:2` | `127.0.0.1:3001:3001` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
