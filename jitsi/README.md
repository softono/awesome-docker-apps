# Jitsi

Self-hosted Jitsi Meet — open-source video conferencing platform

- **Documentation**: https://jitsi.github.io/handbook/docs/devops-guide/devops-guide-docker/
- **Category**: `productivity`
- **Tags**: jitsi,video,conference,webrtc,meeting,self-hosted

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh jitsi
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 jitsi
   ```

2. **Start the service:**
   ```bash
   cd jitsi
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `jitsi-web` | `ghcr.io/jitsi/web:stable-11509` | `-` |
| `prosody` | `ghcr.io/jitsi/prosody:stable-11509` | `-` |
| `jicofo` | `ghcr.io/jitsi/jicofo:stable-11509` | `-` |
| `jvb` | `ghcr.io/jitsi/jvb:stable-11509` | `10000:10000/udp` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_PASSWORD_JICOFO` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_JVB` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `TZ` | `UTC` | Default: `UTC`. |
| `LOG_LEVEL` | `info` | Default: `info`. |
| `JVB_ADVERTISE_IPS` | ``(empty)`` | Optional configuration value. |
| `JVB_STUN_SERVERS` | `stun.l.google.com:19302` | Default: `stun.l.google.com:19302`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
