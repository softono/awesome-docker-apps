# MongoDB

Docker Compose setup for [MongoDB](https://www.mongodb.com/) (`mongo:4.4`), tuned for a 1 GB RAM / 2 CPU core footprint with authentication enabled and its own `mongodb` Docker network.

## Prerequisites

- Docker and Docker Compose

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir mongodb && cd mongodb
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/mongodb/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/mongodb/.env.example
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
| `mongodb` | `mongodb` | MongoDB 4.4 database server (`127.0.0.1:27017`) |

## Documentation

### Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `MONGO_INITDB_ROOT_USERNAME` | `root` | Initial root username created on first boot. |
| `MONGO_INITDB_ROOT_PASSWORD` | Generated (`alnum\|24`) | Password for the root user. |
| `TZ` | `UTC` | Container timezone. |

### `compose.yml` Parameters

- **`mongodb` service (`mongodb`)**:
  - `image`: Uses `mongo:4.4` with `restart: unless-stopped`.
  - `ports`: Publishes `127.0.0.1:27017:27017` so MongoDB is only exposed on localhost.
  - `volumes`: Uses named volumes `mongodb_data:/data/db` and `mongodb_config:/data/configdb`.
  - `mem_limit` / `memswap_limit` / `cpus`: Caps resources at `1g` RAM (no swap) and `2` CPUs.
  - `command`: Enables `--auth`, sets `--wiredTigerCacheSizeGB=0.25`, and logs slow queries with `--slowms=200`.
  - `networks`: Joins the `mongodb` bridge network (`networks.mongodb.name: mongodb`).

## Useful Commands

```bash
# Open a MongoDB shell
docker exec -it mongodb mongo -u root -p

# View logs
docker compose logs -f mongodb

# Stop services
docker compose down
```
