# Redis Insight

Redis Insight lets you do both GUI- and CLI-based interactions in a fully-featured desktop GUI client.

- **Documentation**: https://redis.io/docs/latest/operate/redisinsight/
- **Category**: `database,observability,developer-tools`
- **Tags**: redis,gui,database,monitoring,analytics

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir redis-insight && cd redis-insight
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/redis-insight/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/redis-insight/.env.example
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
   ./scripts/setup.sh redis-insight
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 redis-insight
   ```

2. **Start the service:**
   ```bash
   cd redis-insight
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `redisinsight` | `redis/redisinsight:2.70` | `127.0.0.1:5540:5540` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_PASSWORD_RI_ENCRYPTION_KEY` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `RI_LOG_LEVEL` | `info` | Default: `info`. |
| `RI_FILES_LOGGER` | `true` | Default: `true`. |
| `RI_STDOUT_LOGGER` | `true` | Default: `true`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
