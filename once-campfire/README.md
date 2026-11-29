# Once Campfire

Super simple group chat, without a subscription.

- **Documentation**: https://github.com/basecamp/once-campfire
- **Category**: `messaging`
- **Tags**: campfire,chat,communication,rails,once,basecamp,37signals

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh once-campfire
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 once-campfire
   ```

2. **Start the service:**
   ```bash
   cd once-campfire
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `campfire` | `ghcr.io/basecamp/once-campfire:${TAG:-v1.5.10}` | `127.0.0.1:80:80` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TAG` | `v1.5.10` | Default: `v1.5.10`. |
| `SERVICE_BASE64_64_CAMPFIRE` | `generate_random_key:base64\|64` | Auto-generated 64-byte base64 secret. |
| `VAPID_PUBLIC_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `VAPID_PRIVATE_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `DISABLE_SSL` | `true` | Default: `true`. |
| `SSL_DOMAIN` | `false` | Default: `false`. |
| `SKIP_TELEMETRY` | `true` | Default: `true`. |
| `SENTRY_DSN` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
