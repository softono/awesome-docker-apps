# Honcho

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first.

Honcho is a developer tool to build personalized AI agents with production-ready memory, dialectic reasoning, and stateful dialogue.

- **Documentation**: https://honcho.dev/docs/v3/contributing/self-hosting
- **Category**: `ai`
- **Tags**: ai, memory, llm, agents, rag, postgres, pgvector, redis

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir honcho-main && cd honcho-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/honcho-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/honcho-main/.env.example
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
   ./scripts/setup.sh honcho
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 honcho
   ```

2. **Start the service:**
   ```bash
   cd honcho
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `api` | `ghcr.io/plastic-labs/honcho:v3.6.1` | `127.0.0.1:8000:8000` |
| `deriver` | `ghcr.io/plastic-labs/honcho:v3.6.1` | `-` |
| `database` | `pgvector/pgvector:0.8.7-pg15` | `-` |
| `redis` | `redis:8.10` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `LOG_LEVEL` | `INFO` | Default: `INFO`. |
| `LLM_OPENAI_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
