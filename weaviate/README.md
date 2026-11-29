# Weaviate

Weaviate is an open-source vector database that stores both objects and vectors, allowing for combining vector search with structured filtering.

- **Documentation**: https://weaviate.io/developers/weaviate
- **Category**: `ai`
- **Tags**: ai, vector-database, semantic-search, machine-learning, bm25, embeddings, llm

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir weaviate && cd weaviate
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/weaviate/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/weaviate/.env.example
   ```

2. **Configure `.env`:**

   **Option A: Automated (Recommended)** — Download and run the setup script to create `.env` and automatically generate secure random values for any `generate_random_key:<type>|<length>` placeholders (`alnum`, `hex`, or `base64`):

   **Linux / macOS / Git Bash:**
   ```bash
   curl -fsSL -o setup.sh https://raw.githubusercontent.com/softono/awesome-docker-apps/main/scripts/setup.sh
   chmod +x setup.sh
   ./setup.sh
   ```

   **Windows (PowerShell):**
   ```powershell
   curl.exe -fsSL -o setup.ps1 https://raw.githubusercontent.com/softono/awesome-docker-apps/main/scripts/setup.ps1
   .\setup.ps1
   ```

   **Option B: Manual** — Copy `.env.example` to `.env` and replace any `generate_random_key:<type>|<length>` placeholders manually (for example using `openssl rand -hex 16`):
   ```bash
   cp .env.example .env
   ```

   Open `.env` and customize any domains, ports, or credentials as needed.

3. **Start the service:**
   ```bash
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
