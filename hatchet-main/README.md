# Hatchet

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Hatchet allows you to run background tasks at scale with a high-throughput, low-latency computing service built on an open-source, fault-tolerant queue.

- **Documentation**: https://docs.hatchet.run/self-hosting/docker-compose
- **Category**: `automation`
- **Tags**: ai-agents,background-tasks,data-pipelines,scheduling

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir hatchet-main && cd hatchet-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/hatchet-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/hatchet-main/.env.example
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
   ./scripts/setup.sh hatchet
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 hatchet
   ```

2. **Start the service:**
   ```bash
   cd hatchet
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `hatchet-dashboard` | `ghcr.io/hatchet-dev/hatchet/hatchet-dashboard:v0.120.6` | `127.0.0.1:80:80` |
| `hatchet-engine` | `ghcr.io/hatchet-dev/hatchet/hatchet-engine:v0.120.6` | `-` |
| `postgres` | `postgres:16-alpine` | `-` |
| `rabbitmq` | `rabbitmq:3-management` | `-` |
| `migration` | `ghcr.io/hatchet-dev/hatchet/hatchet-migrate:v0.120.6` | `-` |
| `setup-config` | `ghcr.io/hatchet-dev/hatchet/hatchet-admin:v0.120.6` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `POSTGRES_DB` | `hatchet` | Default: `hatchet`. |
| `SERVER_AUTH_SET_EMAIL_VERIFIED` | `true` | Default: `true`. |
| `SERVER_GRPC_BIND_ADDRESS` | `0.0.0.0` | Default: `0.0.0.0`. |
| `SERVER_GRPC_INSECURE` | `t` | Default: `t`. |
| `RABBITMQ_PORT` | `5672` | Default: `5672`. |
| `SERVER_AUTH_COOKIE_DOMAIN` | `localhost:8080` | Default: `localhost:8080`. |
| `SERVER_AUTH_COOKIE_INSECURE` | `t` | Default: `t`. |
| `SERVER_GRPC_BROADCAST_ADDRESS` | `localhost:7077` | Default: `localhost:7077`. |
| `SERVER_INTERNAL_CLIENT_INTERNAL_GRPC_BROADCAST_ADDRESS` | `hatchet-engine:7070` | Default: `hatchet-engine:7070`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
