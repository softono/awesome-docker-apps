# Openwa

Free, open source, self-hosted WhatsApp API gateway with bundled dashboard.

- **Documentation**: https://github.com/rmyndharis/OpenWA
- **Category**: `messaging`
- **Tags**: whatsapp,api,gateway,messaging,automation,webhooks,open,source

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh openwa
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 openwa
   ```

2. **Start the service:**
   ```bash
   cd openwa
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `openwa` | `ghcr.io/rmyndharis/openwa:0.30.3` | `127.0.0.1:2785:2785` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `OPENWA_PIDS_LIMIT` | `2048` | Default: `2048`. |
| `OPENWA_MEM_LIMIT` | `2g` | Default: `2g`. |
| `LOG_LEVEL` | `info` | Default: `info`. |
| `SERVICE_URL_OPENWA` | `http://127.0.0.1:2785` | Public/local URL for the service. |
| `SERVICE_PASSWORD_OPENWA` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `ENGINE_TYPE` | `whatsapp-web.js` | Default: `whatsapp-web.js`. |
| `AUTO_START_SESSIONS` | `false` | Default: `false`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
