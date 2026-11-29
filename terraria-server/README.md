# Terraria Server

Docker multi-arch Image for Terraria Server.

- **Documentation**: https://github.com/hexlo/terraria-server-docker
- **Category**: `games`
- **Tags**: terraria

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh terraria-server
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 terraria-server
   ```

2. **Start the service:**
   ```bash
   cd terraria-server
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `terraria-server` | `hexlo/terraria-server-docker:1.4.5.8` | `7777:7777` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `WORLDPATH` | `/root/.local/share/Terraria/Worlds` | Default: `/root/.local/share/Terraria/Worlds`. |
| `AUTOCREATE` | `2` | Default: `2`. |
| `WORLD` | `world1.wld` | Default: `world1.wld`. |
| `DIFFICULTY` | `1` | Default: `1`. |
| `MAXPLAYERS` | `8` | Default: `8`. |
| `SERVICE_PASSWORD_TERRARIA` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `MOTD` | `Welcome to the server!` | Default: `Welcome to the server!`. |
| `LANGUAGE` | `en/US` | Default: `en/US`. |
| `SECURE` | `1` | Default: `1`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
