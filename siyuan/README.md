# Siyuan

A privacy-first, self-hosted, fully open source personal knowledge management software, written in typescript and golang.

- **Documentation**: https://github.com/siyuan-note/siyuan
- **Category**: `documentation`
- **Tags**: note-taking,markdown,pkm

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh siyuan
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 siyuan
   ```

2. **Start the service:**
   ```bash
   cd siyuan
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `siyuan` | `b3log/siyuan:v3.8.10` | `127.0.0.1:6806:6806` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TZ` | `UTC` | Default: `UTC`. |
| `SERVICE_PASSWORD_SIYUAN` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
