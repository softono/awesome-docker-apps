# Jitsi

Self-hosted Jitsi Meet — open-source video conferencing platform

- **Documentation**: https://jitsi.github.io/handbook/docs/devops-guide/devops-guide-docker/
- **Category**: `productivity`
- **Tags**: jitsi,video,conference,webrtc,meeting,self-hosted

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir jitsi && cd jitsi
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/jitsi/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/jitsi/.env.example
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
