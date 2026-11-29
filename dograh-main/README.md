# Dograh

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first.

Dograh is an open-source, self-hostable voice AI platform (an alternative to Vapi/Retell) with a visual workflow builder, MCP support, and telephony integrations.

- **Documentation**: https://docs.dograh.com
- **Category**: `ai`
- **Tags**: ai,voice,voice-ai,agent,telephony,ivr,webrtc,stun,turn,coturn,conversational-ai,mcp,vapi-alternative,retell-alternative

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh dograh
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 dograh
   ```

2. **Start the service:**
   ```bash
   cd dograh
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `postgres` | `pgvector/pgvector:pg17` | `-` |
| `redis` | `redis:7` | `-` |
| `minio` | `ghcr.io/coollabsio/minio:RELEASE.2025-10-15T17-29-55Z` | `-` |
| `api` | `dograhai/dograh-api:1.51.0` | `-` |
| `coturn` | `coturn/coturn:4.8.0` | `3478:3478/tcp, 3478:3478/udp, 5349:5349/tcp, 5349:5349/udp, 49152-49200:49152-49200/udp` |
| `ui` | `dograhai/dograh-ui:1.51.0` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `dograh` | Default: `dograh`. |
| `SERVICE_PASSWORD_REDIS` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_USER_MINIO` | `minio` | Username for minio. |
| `SERVICE_PASSWORD_MINIO` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `ENVIRONMENT` | `production` | Default: `production`. |
| `LOG_LEVEL` | `INFO` | Default: `INFO`. |
| `ENABLE_SIGNUP` | `true` | Default: `true`. |
| `SERVICE_URL_API` | `http://127.0.0.1:3010` | Public/local URL for the service. |
| `SERVICE_FQDN_API` | `localhost` | Domain/hostname for the service. |
| `ENABLE_AWS_S3` | `false` | Default: `false`. |
| `AWS_ACCESS_KEY_ID` | ``(empty)`` | Optional configuration value. |
| `AWS_SECRET_ACCESS_KEY` | ``(empty)`` | Optional configuration value. |
| `S3_BUCKET` | ``(empty)`` | Optional configuration value. |
| `S3_REGION` | `us-east-1` | Default: `us-east-1`. |
| `S3_ENDPOINT_URL` | ``(empty)`` | Optional configuration value. |
| `SERVICE_URL_MINIO_9000` | `http://127.0.0.1:9000` | Public/local URL for the service. |
| `FASTAPI_WORKERS` | `1` | Default: `1`. |
| `SERVICE_PASSWORD_64_OSSJWT` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `ENABLE_TELEMETRY` | `true` | Default: `true`. |
| `TURN_EXTERNAL_IP` | ``(empty)`` | Required configuration value (set before starting). |
| `TURN_PORT` | `3478` | Default: `3478`. |
| `TURN_TLS_PORT` | `5349` | Default: `5349`. |
| `SERVICE_PASSWORD_64_TURN` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `FORCE_TURN_RELAY` | `false` | Default: `false`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
