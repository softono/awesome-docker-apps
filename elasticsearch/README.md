# Elasticsearch

Elasticsearch is free and Open Source, Distributed, RESTful Search Engine.

- **Documentation**: https://www.elastic.co/products/elasticsearch
- **Category**: `search`
- **Tags**: search,engine,fulltext,full,text,elasticsearch

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir elasticsearch && cd elasticsearch
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/elasticsearch/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/elasticsearch/.env.example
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
