# Chroma

Chroma is the open-source search and retrieval database for AI applications.

- **Documentation**: https://cookbook.chromadb.dev/
- **Category**: `ai`
- **Tags**: ai,vector-database,semantic-search,machine-learning,bm25,embeddings,llm

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh chroma
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 chroma
   ```

2. **Start the service:**
   ```bash
   cd chroma
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `chromadb` | `chromadb/chroma:1.5.9` | `127.0.0.1:8000:8000` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
