# Typesense

Cutting-edge, in-memory search engine for mere mortals. Knowledge of rocket science optional.

- **Documentation**: https://typesense.org/docs
- **Category**: `search`
- **Tags**: search, search-engine, search-api, elasticsearch-alternative

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh typesense
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 typesense
   ```

2. **Start the service:**
   ```bash
   cd typesense
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `typesense` | `typesense/typesense:30.2` | `127.0.0.1:8108:8108` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TYPESENSE_ENABLE_CORS` | `true` | Default: `true`. |
| `TYPESENSE_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
