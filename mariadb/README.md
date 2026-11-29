# MariaDB

Docker Compose setup for [MariaDB](https://mariadb.org/) (`mariadb:12.3`), tuned for a 1 GB RAM / 2 CPU core footprint with its own `mariadb` Docker network.

## Prerequisites

- Docker and Docker Compose

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir mariadb && cd mariadb
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/mariadb/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/mariadb/.env.example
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
| `mariadb` | `mariadb` | MariaDB 12.3 database server (`127.0.0.1:3306`) |

## Documentation

### Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `MARIADB_ROOT_PASSWORD` | Generated (`alnum\|24`) | Password for the `root` database user. |
| `TZ` | `UTC` | Container timezone. |

### `compose.yml` Parameters

- **`mariadb` service (`mariadb`)**:
  - `image`: Uses `mariadb:12.3` with `restart: unless-stopped`.
  - `ports`: Publishes `127.0.0.1:3306:3306` so MariaDB is only exposed on localhost.
  - `volumes`: Uses named volume `mariadb_data:/var/lib/mysql` for persistent database storage.
  - `mem_limit` / `memswap_limit` / `cpus`: Caps resources at `1g` RAM (no swap) and `2` CPUs.
  - `command`: Configures `utf8mb4` / `utf8mb4_unicode_ci`, UTC default timezone, and 1 GB tuning (`--innodb-buffer-pool-size=256M`, `--innodb-log-file-size=64M`, `--max-connections=40`, `--performance-schema=OFF`, `--innodb-flush-method=O_DIRECT`, `--skip-log-bin`).
  - `networks`: Joins the `mariadb` bridge network (`networks.mariadb.name: mariadb`).

## Useful Commands

```bash
# Open a MariaDB shell
docker exec -it mariadb mariadb -u root -p

# View logs
docker compose logs -f mariadb

# Stop services
docker compose down
```
