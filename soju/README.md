# Soju

A user-friendly IRC bouncer with a modern web interface

- **Documentation**: https://soju.im/
- **Category**: `communication`
- **Tags**: irc, bouncer, chat, messaging, relay

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh soju
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 soju
   ```

2. **Start the service:**
   ```bash
   cd soju
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `soju` | `codeberg.org/emersion/soju:v0.11.1` | `127.0.0.1:80:80` |
| `gamja` | `codeberg.org/emersion/gamja:latest` | `-` |

## Included Files

- `soju/config`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
