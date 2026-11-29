# Redis

Docker Compose setup for [Redis](https://redis.io/) (`redis:latest`) with persistent storage, a health check, and its own shared `redis` Docker network.

## Prerequisites

- Docker and Docker Compose

## Getting Started

1. **Start the service:**
   ```bash
   cd redis
   docker compose up -d
   ```

2. **Connect to Redis:**
   - From the host: `127.0.0.1:6379`
   - From other stacks joining the `redis` network: `redis:6379`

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
