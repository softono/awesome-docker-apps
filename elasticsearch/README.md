# Elasticsearch

Elasticsearch is free and Open Source, Distributed, RESTful Search Engine.

- **Documentation**: https://www.elastic.co/products/elasticsearch
- **Category**: `search`
- **Tags**: search,engine,fulltext,full,text,elasticsearch

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh elasticsearch
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 elasticsearch
   ```

2. **Start the service:**
   ```bash
   cd elasticsearch
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `elasticsearch` | `docker.elastic.co/elasticsearch/elasticsearch-wolfi:8.19.0` | `127.0.0.1:9200:9200` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_PASSWORD_ELASTICSEARCH` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
