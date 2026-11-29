# Livekit

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first.

Self-hosted real-time audio and video infrastructure

- **Documentation**: https://docs.livekit.io/transport/self-hosting/
- **Category**: `messaging`
- **Tags**: livekit,webrtc,audio,video,realtime

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir livekit-main && cd livekit-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/livekit-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/livekit-main/.env.example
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
