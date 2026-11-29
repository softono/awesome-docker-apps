# Stremio Server

Docker Compose setup for [Stremio Server](https://hub.docker.com/r/stremio/server) (`stremio/server:latest`) with persistent local state.

## Prerequisites

- Docker and Docker Compose

## Getting Started

Download only this app's `compose.yml` without cloning the entire repository:

1. **Create a directory and download `compose.yml`:**
   ```bash
   mkdir stremio && cd stremio
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/stremio/compose.yml
   ```

2. **Start the service:**
   ```bash
   docker compose up -d
   ```

## Services

| Service | Container | Purpose |
| --- | --- | --- |
| `stremio` | `stremio` | Stremio streaming server (`:11470`) |

## Documentation

### `compose.yml` Parameters

- **`stremio` service (`stremio`)**:
  - `image`: Uses `stremio/server:latest` with `restart: unless-stopped`.
  - `ports`: Publishes `11470:11470`.
  - `environment`: Sets `NO_CORS=1`.
  - `volumes`: Mounts `./data:/root/.stremio-server` for persistent server cache and settings.

## Useful Commands

```bash
# View logs
docker compose logs -f stremio

# Stop services
docker compose down
```
