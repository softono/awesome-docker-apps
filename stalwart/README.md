# Stalwart

Modern mail server platform

- **Documentation**: https://stalw.art/docs/
- **Category**: `Mail`
- **Tags**: mail,smtp,imap,pop3,jmap,email,sieve,messaging

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh stalwart
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 stalwart
   ```

2. **Start the service:**
   ```bash
   cd stalwart
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `stalwart` | `stalwartlabs/stalwart:v1.1.0` | `25:25, 465:465, 587:587, 993:993, 995:995, 143:143, 110:110, 4190:4190` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
