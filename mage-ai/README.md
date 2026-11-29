# Mage Ai

Build, run, and manage data pipelines for integrating and transforming data.

- **Documentation**: https://docs.mage.ai
- **Category**: `automation`
- **Tags**: data,dbt,etl,pipelines

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh mage-ai
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 mage-ai
   ```

2. **Start the service:**
   ```bash
   cd mage-ai
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `mage-ai` | `mageai/mageai:0.9.80` | `127.0.0.1:6789:6789` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
