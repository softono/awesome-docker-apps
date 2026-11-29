# Influxdb

Open source time series database for metrics, events, and analytics.

- **Documentation**: https://docs.influxdata.com/influxdb/
- **Category**: `databases`
- **Tags**: influxdb,time series,metrics,iot,monitoring,telegraf

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh influxdb
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 influxdb
   ```

2. **Start the service:**
   ```bash
   cd influxdb
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `influxdb` | `influxdb:2.9-alpine` | `127.0.0.1:8086:8086` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
