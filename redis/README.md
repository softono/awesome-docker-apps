# Redis

Docker Compose setup for [Redis](https://redis.io/) (`redis:latest`) with persistent storage, a health check, and its own shared `redis` Docker network.

## Prerequisites

- Docker and Docker Compose

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir redis && cd redis
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/redis/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/redis/.env.example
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

| Service | Container | Purpose |
| --- | --- | --- |
| `redis` | `redis` | Redis server (`:6379`) |

## Documentation

### Environment Variables

| Variable | Default | Description |
| --- | --- | --- |
| `TZ` | `UTC` | Container timezone. |

### `compose.yml` Parameters

- **`redis` service (`redis`)**:
  - `image`: Uses `redis:latest` with `restart: unless-stopped`.
  - `ports`: Publishes `6379:6379`.
  - `volumes`: Uses named volume `redis-data:/data` for persistent storage.
  - `healthcheck`: Runs `redis-cli ping` every `10s` (`timeout: 5s`, `retries: 5`, `start_period: 10s`).
  - `networks`: Creates the `redis` bridge network (`networks.redis.name: redis`) so other stacks can attach to it as an external network.

## Useful Commands

```bash
# Open a redis-cli session
docker exec -it redis redis-cli

# Check container health and status
docker compose ps

# View logs
docker compose logs -f redis

# Stop services
docker compose down
```
