# Opensearch

OpenSearch is an open-source search and analytics engine.

- **Documentation**: https://docs.opensearch.org/latest
- **Category**: `search`
- **Tags**: search,engine,fulltext,full,text,opensearch

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh opensearch
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 opensearch
   ```

2. **Start the service:**
   ```bash
   cd opensearch
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `opensearch` | `opensearchproject/opensearch:3.10.1` | `127.0.0.1:9200:9200` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_PASSWORD_OPENSEARCH` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
