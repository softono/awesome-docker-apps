# Buzz

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Self-hostable workspace where humans and AI agents collaborate on a Nostr relay you own.

- **Documentation**: https://github.com/block/buzz
- **Category**: `messaging`
- **Tags**: buzz,chat,nostr,agents,ai,collaboration,relay,block

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir buzz-main && cd buzz-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/buzz-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/buzz-main/.env.example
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

| Service | Image | Ports |
| --- | --- | --- |
| `buzz` | `ghcr.io/block/buzz:${BUZZ_TAG:-0.3.0}` | `127.0.0.1:3000:3000` |
| `postgres` | `postgres:17-alpine` | `-` |
| `redis` | `redis:7-alpine` | `-` |
| `minio` | `pgsty/silo:RELEASE.2026-10-15T00-00-00Z` | `-` |
| `minio-init` | `pgsty/silo:RELEASE.2026-10-15T00-00-00Z` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `BUZZ_TAG` | `0.3.0` | Default: `0.3.0`. |
| `SERVICE_FQDN_BUZZ` | `localhost` | Domain/hostname for the service. |
| `SERVICE_URL_BUZZ` | `http://127.0.0.1:3000` | Public/local URL for the service. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `buzz` | Default: `buzz`. |
| `SERVICE_PASSWORD_REDIS` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_USER_MINIO` | `minio` | Username for minio. |
| `SERVICE_PASSWORD_MINIO` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `BUZZ_S3_BUCKET` | `buzz-media` | Default: `buzz-media`. |
| `SERVICE_HEX_64_RELAYKEY` | `generate_random_key:hex\|64` | Auto-generated 64-character hex key. |
| `SERVICE_HEX_64_GITHMAC` | `generate_random_key:hex\|64` | Auto-generated 64-character hex key. |
| `BUZZ_AUTO_MIGRATE` | `true` | Default: `true`. |
| `BUZZ_GIT_CONFORMANCE_PROBE` | `true` | Default: `true`. |
| `BUZZ_REQUIRE_AUTH_TOKEN` | `true` | Default: `true`. |
| `BUZZ_REQUIRE_RELAY_MEMBERSHIP` | `false` | Default: `false`. |
| `BUZZ_ALLOW_NIP_OA_AUTH` | `true` | Default: `true`. |
| `RELAY_OWNER_PUBKEY` | ``(empty)`` | Required configuration value (set before starting). |
| `RUST_LOG` | `buzz_relay=info,buzz_db=info,buzz_auth=info,buzz_pubsub=info,tower_http=info` | Default: `buzz_relay=info,buzz_db=info,buzz_auth=info,buzz_pubsub=info,tower_http=info`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
