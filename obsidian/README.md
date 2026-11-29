# Obsidian

Note-taking app with linking, organizing, and hundreds of plugins - runs in your browser via remote desktop

- **Documentation**: https://docs.linuxserver.io/images/docker-obsidian
- **Category**: `productivity`
- **Tags**: notes,obsidian,markdown,desktop,gui,productivity

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh obsidian
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 obsidian
   ```

2. **Start the service:**
   ```bash
   cd obsidian
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `obsidian` | `lscr.io/linuxserver/obsidian:1.15.1` | `127.0.0.1:3000:3000` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `PUID` | `1000` | Default: `1000`. |
| `PGID` | `1000` | Default: `1000`. |
| `TZ` | `Etc/UTC` | Default: `Etc/UTC`. |
| `SERVICE_USER_OBSIDIAN` | `admin` | Default username. |
| `SERVICE_PASSWORD_OBSIDIAN` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
