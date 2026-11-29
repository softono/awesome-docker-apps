# Peertube

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Free, open-source and decentralized video platform.

- **Documentation**: https://docs.joinpeertube.org/install/docker
- **Category**: `media`
- **Tags**: video,fediverse,activitypub,youtube,streaming,self-hosted

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh peertube
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 peertube
   ```

2. **Start the service:**
   ```bash
   cd peertube
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `peertube` | `chocobozzz/peertube:v8.3.2` | `127.0.0.1:9000:9000` |
| `postgres` | `postgres:17-alpine` | `-` |
| `redis` | `redis:8-alpine` | `-` |
| `postfix` | `mwader/postfix-relay:1.2.17` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_FQDN_PEERTUBE` | `localhost` | Domain/hostname for the service. |
| `PEERTUBE_WEBSERVER_PORT` | `443` | Default: `443`. |
| `PEERTUBE_WEBSERVER_HTTPS` | `true` | Default: `true`. |
| `SERVICE_HEX_32_PEERTUBESECRET` | `generate_random_key:hex\|32` | Auto-generated 32-character hex key. |
| `SERVICE_USER_POSTGRESQL` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRESQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `peertube` | Default: `peertube`. |
| `PEERTUBE_ADMIN_EMAIL` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
