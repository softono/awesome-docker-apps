# Zammad

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

A web-based, open-source helpdesk and customer support platform.

- **Documentation**: https://docs.zammad.org/en/latest/install/docker-compose.html
- **Category**: `helpdesk`
- **Tags**: zammad,helpdesk,ticketing,customer-support,customer-service,support

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir zammad-main && cd zammad-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/zammad-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/zammad-main/.env.example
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
   ./scripts/setup.sh zammad
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 zammad
   ```

2. **Start the service:**
   ```bash
   cd zammad
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `zammad-backup` | `ghcr.io/zammad/zammad:7.1.3-0006` | `127.0.0.1:8080:8080` |
| `zammad-elasticsearch` | `elasticsearch:9.5.2` | `-` |
| `zammad-init` | `ghcr.io/zammad/zammad:7.1.3-0006` | `-` |
| `zammad-memcached` | `memcached:1.6.45-alpine` | `-` |
| `zammad` | `ghcr.io/zammad/zammad:7.1.3-0006` | `-` |
| `zammad-postgresql` | `postgres:17.11-alpine` | `-` |
| `zammad-railsserver` | `ghcr.io/zammad/zammad:7.1.3-0006` | `-` |
| `zammad-redis` | `redis:8.10.1-alpine` | `-` |
| `zammad-scheduler` | `ghcr.io/zammad/zammad:7.1.3-0006` | `-` |
| `zammad-websocket` | `ghcr.io/zammad/zammad:7.1.3-0006` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `POSTGRES_DB` | `zammad_production` | Default: `zammad_production`. |
| `POSTGRES_USER` | `zammad` | Default: `zammad`. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `ELASTICSEARCH_ENABLED` | `true` | Default: `true`. |
| `ELASTICSEARCH_NAMESPACE` | `zammad` | Default: `zammad`. |
| `ELASTICSEARCH_REINDEX` | `true` | Default: `true`. |
| `BACKUP_TIME` | `03:00` | Default: `03:00`. |
| `BACKUP_ON_START` | `false` | Default: `false`. |
| `HOLD_DAYS` | `10` | Default: `10`. |
| `TZ` | `UTC` | Default: `UTC`. |
| `NGINX_CLIENT_MAX_BODY_SIZE` | `50M` | Default: `50M`. |
| `NGINX_SERVER_SCHEME` | `https` | Default: `https`. |
| `RAILS_TRUSTED_PROXIES` | `127.0.0.1,::1,10.0.0.0/8,172.16.0.0/12,192.168.0.0/16` | Default: `127.0.0.1,::1,10.0.0.0/8,172.16.0.0/12,192.168.0.0/16`. |
| `ZAMMAD_HTTP_TYPE` | `https` | Default: `https`. |
| `SERVICE_FQDN_ZAMMAD` | `localhost` | Domain/hostname for the service. |
| `ELASTICSEARCH_JAVA_OPTS` | `-Xms1g -Xmx1g` | Default: `-Xms1g -Xmx1g`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
