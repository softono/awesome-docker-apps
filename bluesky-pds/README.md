# Bluesky Pds

Bluesky PDS (Personal Data Server)

- **Documentation**: https://github.com/bluesky-social/pds
- **Category**: `backend`
- **Tags**: bluesky, pds, platform

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir bluesky-pds && cd bluesky-pds
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/bluesky-pds/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/bluesky-pds/.env.example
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
   ./scripts/setup.sh bluesky-pds
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 bluesky-pds
   ```

2. **Start the service:**
   ```bash
   cd bluesky-pds
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `pds` | `ghcr.io/bluesky-social/pds:0.4.5051` | `127.0.0.1:3000:3000` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_FQDN_PDS` | `localhost` | Domain/hostname for the service. |
| `SERVICE_HEX_64_JWTSECRET` | `generate_random_key:hex\|64` | Auto-generated 64-character hex key. |
| `SERVICE_PASSWORD_ADMIN` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `PDS_ADMIN_EMAIL` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_HEX_64_ROTATIONKEY` | `generate_random_key:hex\|64` | Auto-generated 64-character hex key. |
| `PDS_DATA_DIRECTORY` | `/pds` | Default: `/pds`. |
| `PDS_BLOB_UPLOAD_LIMIT` | `104857600` | Default: `104857600`. |
| `PDS_DID_PLC_URL` | `https://plc.directory` | Default: `https://plc.directory`. |
| `PDS_EMAIL_FROM_ADDRESS` | ``(empty)`` | Required configuration value (set before starting). |
| `PDS_EMAIL_SMTP_URL` | ``(empty)`` | Required configuration value (set before starting). |
| `PDS_BSKY_APP_VIEW_URL` | `https://api.bsky.app` | Default: `https://api.bsky.app`. |
| `PDS_BSKY_APP_VIEW_DID` | `did:web:api.bsky.app` | Default: `did:web:api.bsky.app`. |
| `PDS_REPORT_SERVICE_URL` | `https://mod.bsky.app/xrpc/com.atproto.moderation.createReport` | Default: `https://mod.bsky.app/xrpc/com.atproto.moderation.createReport`. |
| `PDS_REPORT_SERVICE_DID` | `did:plc:ar7c4by46qjdydhdevvrndac` | Default: `did:plc:ar7c4by46qjdydhdevvrndac`. |
| `PDS_CRAWLERS` | `https://bsky.network` | Default: `https://bsky.network`. |
| `LOG_ENABLED` | `true` | Default: `true`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
