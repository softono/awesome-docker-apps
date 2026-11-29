# Opensearch

OpenSearch is an open-source search and analytics engine.

- **Documentation**: https://docs.opensearch.org/latest
- **Category**: `search`
- **Tags**: search,engine,fulltext,full,text,opensearch

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir opensearch && cd opensearch
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/opensearch/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/opensearch/.env.example
   ```

2. **Configure `.env`:**
   ```bash
   cp .env.example .env
   ```
   Open `.env` and customize domains, ports, or credentials. If the file contains any `generate_random_key:<type>|<length>` placeholders, replace them with your own secure random values (for example using `openssl rand -hex 16`).

3. **Start the service:**
   ```bash
   docker compose up -d
   ```

### Method 2: Clone the Full Repository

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
