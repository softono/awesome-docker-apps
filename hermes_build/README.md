# Hermes

Docker Compose setup for building and running the Hermes agent gateway (`hermes-agent:local`) from `./source` using host networking.

## Prerequisites

- Git
- Docker and Docker Compose
- Local source repository placed in `hermes/source` containing a `Dockerfile`

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir hermes_build && cd hermes_build
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/hermes_build/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/hermes_build/.env.example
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
| `gateway` | `hermes` | Hermes agent gateway (`gateway run`, host network) |

## Documentation

### Environment Variables (`.env.examle` / `.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `HERMES_UID` | `10000` | UID used inside the container. |
| `HERMES_GID` | `10000` | GID used inside the container. |
| `API_SERVER_KEY` | `YOUR_RANDOM_API_KEY` | API key for authenticating gateway API requests. |
| `HERMES_USERNAME` | `creator` | Username for Hermes authentication. |
| `HERMES_PASSWORD` | `YOUR_STRONG_PASSWORD` | Password for Hermes authentication. |
| `HERMES_AUTH_SECRET` | `YOUR_RANDOM_SECRET` | Secret used for Hermes auth signing. |

### `compose.yml` Parameters

- **`gateway` service (`hermes`)**:
  - `build`: Builds from `./source` using `./source/Dockerfile` and tags the image as `hermes-agent:local`.
  - `network_mode: host`: Shares the host network stack directly.
  - `volumes`: Mounts `./data:/opt/data` for persistent data.
  - `environment`: Sets `HERMES_UID`, `HERMES_GID`, `API_SERVER_HOST=0.0.0.0`, and `API_SERVER_KEY`.
  - `command`: Runs `["gateway", "run"]`.
  - `restart`: `unless-stopped`.

## Useful Commands

```bash
# View logs
docker compose logs -f gateway

# Rebuild and restart
docker compose up -d --build

# Stop services
docker compose down
```
