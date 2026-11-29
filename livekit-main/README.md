# Livekit

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first.

Self-hosted real-time audio and video infrastructure

- **Documentation**: https://docs.livekit.io/transport/self-hosting/
- **Category**: `messaging`
- **Tags**: livekit,webrtc,audio,video,realtime

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh livekit
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 livekit
   ```

2. **Start the service:**
   ```bash
   cd livekit
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `livekit` | `livekit/livekit-server:v1.13.11` | `7881:7881/tcp, 7882-7889:7882-7889/udp` |
| `redis` | `redis:8.12.0-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_LIVEKIT` | `admin` | Default username. |
| `SERVICE_PASSWORD_64_LIVEKIT` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `SERVICE_PASSWORD_64_REDIS` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `LIVEKIT_NODE_IP` | ``(empty)`` | Optional configuration value. |
| `LIVEKIT_USE_EXTERNAL_IP` | `true` | Default: `true`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
