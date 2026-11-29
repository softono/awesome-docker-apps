# Grafana

Grafana is the open source analytics & monitoring solution for every database.

- **Documentation**: https://grafana.com
- **Category**: `monitoring`
- **Tags**: grafana,analytics,monitoring,dashboard

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh grafana
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 grafana
   ```

2. **Start the service:**
   ```bash
   cd grafana
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `grafana` | `grafana/grafana:13.3.1` | `127.0.0.1:3000:3000` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_GRAFANA` | `http://127.0.0.1:3000` | Public/local URL for the service. |
| `SERVICE_FQDN_GRAFANA` | `localhost` | Domain/hostname for the service. |
| `SERVICE_PASSWORD_GRAFANA` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
