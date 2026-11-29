# Executor

Self-hosted AI agent integrations and code execution server.

- **Documentation**: https://executor.sh/docs/hosted/docker
- **Category**: `development`
- **Tags**: executor,ai,agents,mcp,automation,development

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir executor && cd executor
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/executor/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/executor/.env.example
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
   ./scripts/setup.sh executor
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 executor
   ```

2. **Start the service:**
   ```bash
   cd executor
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `executor` | `ghcr.io/rhyssullivan/executor-selfhost:${EXECUTOR_VERSION:-1.6.10}` | `127.0.0.1:4788:4788` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `EXECUTOR_VERSION` | `1.6.10` | Default: `1.6.10`. |
| `SERVICE_URL_EXECUTOR_4788` | `http://127.0.0.1:4788` | Public/local URL for the service. |
| `EXECUTOR_HOST` | `0.0.0.0` | Default: `0.0.0.0`. |
| `PORT` | `4788` | Default: `4788`. |
| `EXECUTOR_DB_PATH` | `/data/data.db` | Default: `/data/data.db`. |
| `EXECUTOR_ORG_NAME` | `Default` | Default: `Default`. |
| `EXECUTOR_ORG_SLUG` | `default` | Default: `default`. |
| `EXECUTOR_ALLOW_LOCAL_NETWORK` | `false` | Default: `false`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
