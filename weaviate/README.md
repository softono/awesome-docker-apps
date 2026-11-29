# Weaviate

Weaviate is an open-source vector database that stores both objects and vectors, allowing for combining vector search with structured filtering.

- **Documentation**: https://weaviate.io/developers/weaviate
- **Category**: `ai`
- **Tags**: ai, vector-database, semantic-search, machine-learning, bm25, embeddings, llm

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh weaviate
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 weaviate
   ```

2. **Start the service:**
   ```bash
   cd weaviate
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `weaviate` | `cr.weaviate.io/semitechnologies/weaviate:1.40.5` | `127.0.0.1:8080:8080` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `DISABLE_TELEMETRY` | `true` | Default: `true`. |
| `QUERY_DEFAULTS_LIMIT` | `1000` | Default: `1000`. |
| `LOG_LEVEL` | `info` | Default: `info`. |
| `GOMEMLIMIT` | `1024MiB` | Default: `1024MiB`. |
| `GOMAXPROCS` | `2` | Default: `2`. |
| `AUTHENTICATION_ANONYMOUS_ACCESS_ENABLED` | `false` | Default: `false`. |
| `AUTHORIZATION_ADMINLIST_USERS` | `admin@example.com` | Default: `admin@example.com`. |
| `AUTHENTICATION_APIKEY_USERS` | `admin@example.com` | Default: `admin@example.com`. |
| `AUTHENTICATION_APIKEY_ENABLED` | `true` | Default: `true`. |
| `SERVICE_PASSWORD_APIKEYS` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `ENABLE_MODULES` | `text2vec-openai,generative-openai,qna-openai` | Default: `text2vec-openai,generative-openai,qna-openai`. |
| `CLUSTER_HOSTNAME` | `node1` | Default: `node1`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
