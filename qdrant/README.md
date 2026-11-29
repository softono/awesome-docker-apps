# Qdrant

Qdrant is a vector similarity search engine that provides a production-ready service with a convenient API to store, search, and manage points (i.e. vectors) with an additional payload.

- **Documentation**: https://qdrant.tech/documentation/
- **Category**: `database`
- **Tags**: ai, vector-database, semantic-search, machine-learning, bm25, embeddings, llm

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh qdrant
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 qdrant
   ```

2. **Start the service:**
   ```bash
   cd qdrant
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `qdrant` | `qdrant/qdrant:v1.20.1` | `127.0.0.1:6333:6333` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_PASSWORD_QDRANTAPIKEY` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
