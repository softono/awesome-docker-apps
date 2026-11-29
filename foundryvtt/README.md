# Foundryvtt

Foundry Virtual Tabletop is a self-hosted & modern roleplaying platform

- **Documentation**: https://foundryvtt.com/kb/
- **Category**: `games`
- **Tags**: foundryvtt,foundry,vtt,ttrpg,roleplaying

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh foundryvtt
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 foundryvtt
   ```

2. **Start the service:**
   ```bash
   cd foundryvtt
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `foundryvtt` | `felddy/foundryvtt:14.370.0` | `127.0.0.1:30000:30000` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `FOUNDRY_USERNAME` | ``(empty)`` | Required configuration value (set before starting). |
| `FOUNDRY_PASSWORD` | ``(empty)`` | Required configuration value (set before starting). |
| `FOUNDRY_RELEASE_URL` | ``(empty)`` | Required configuration value (set before starting). |
| `FOUNDRY_LICENSE_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `FOUNDRY_ADMIN` | `atropos` | Default: `atropos`. |
| `FOUNDRY_HOSTNAME` | ``(empty)`` | Required configuration value (set before starting). |
| `FOUNDRY_ROUTE_PREFIX` | ``(empty)`` | Required configuration value (set before starting). |
| `FOUNDRY_PROXY_PORT` | `80` | Default: `80`. |
| `FOUNDRY_PROXY_SSL` | `true` | Default: `true`. |
| `FOUNDRY_AWS_CONFIG` | ``(empty)`` | Required configuration value (set before starting). |
| `FOUNDRY_LANGUAGE` | `en.core` | Default: `en.core`. |
| `FOUNDRY_CSS_THEME` | `foundry` | Default: `foundry`. |
| `FOUNDRY_MINIFY_STATIC_FILES` | `true` | Default: `true`. |
| `FOUNDRY_WORLD` | ``(empty)`` | Required configuration value (set before starting). |
| `FOUNDRY_TELEMETRY` | `false` | Default: `false`. |
| `TIMEZONE` | `UTC` | Default: `UTC`. |
| `FOUNDRY_DATA` | `/data/foundryvtt` | Default: `/data/foundryvtt`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
