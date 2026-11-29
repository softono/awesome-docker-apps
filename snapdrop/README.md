# Snapdrop

A self-hosted file-sharing service for secure and convenient file transfers, whether on a local network or the internet.

- **Documentation**: https://github.com/RobinLinus/snapdrop
- **Category**: `productivity`
- **Tags**: file, sharing, transfer, local, network, internet

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh snapdrop
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 snapdrop
   ```

2. **Start the service:**
   ```bash
   cd snapdrop
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `snapdrop` | `linuxserver/snapdrop:version-b8b78cc2` | `127.0.0.1:80:80` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
