# Hermes

Docker Compose setup for running the official Hermes agent gateway and built-in web dashboard (`nousresearch/hermes-agent:latest`).

- **`hermes_data` volume**: Persists `/opt/data` inside a Docker named volume so Linux file permissions (`chmod`/`chown`) work properly on Windows/macOS.

## Prerequisites

- Docker and Docker Compose

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir hermes && cd hermes
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/hermes/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/hermes/.env.example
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

| Service | Container | Ports | Purpose |
| --- | --- | --- | --- |
| `gateway` | `hermes` | `8642`, `9119` | Hermes agent gateway (`gateway run`) + built-in web dashboard |

## Documentation

### Environment Variables (`.env.example` / `.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `HERMES_UID` | `10000` | UID used inside the container. |
| `HERMES_GID` | `10000` | GID used inside the container. |
| `API_SERVER_KEY` | `generate_random_key:alnum\|32` | API key for authenticating gateway API requests. |
| `HERMES_USERNAME` | `creator` | Username for Hermes dashboard basic auth (`HERMES_DASHBOARD_BASIC_AUTH_USERNAME`). |
| `HERMES_PASSWORD` | `generate_random_key:alnum\|24` | Password for Hermes dashboard basic auth (`HERMES_DASHBOARD_BASIC_AUTH_PASSWORD`). |
| `HERMES_AUTH_SECRET` | `generate_random_key:base64\|32` | Secret used for Hermes auth signing. |

## Browser Connect (Chrome Remote Debugging)

To let Hermes inside the Docker container control your host's Chrome browser via CDP, enable remote debugging in Chrome (`chrome://inspect/#remote-debugging`), then forward port `9222` from the host into the container over SSH:

1. **Run inside the `hermes` container** (forwards `127.0.0.1:9222` from your host OS into the container; requires OpenSSH Server on the host):
   ```bash
   ssh -N -o ServerAliveInterval=60 -L 127.0.0.1:9222:127.0.0.1:9222 username@HOST_IP
   ```

2. **Run in Windows PowerShell** to print the exact `/browser connect` command using Chrome's active `DevToolsActivePort` file:
   ```powershell
   $f="$env:LOCALAPPDATA\Google\Chrome\User Data\DevToolsActivePort"; $p=Get-Content $f; "/browser connect ws://127.0.0.1:$($p[0])$($p[1])"
   ```

3. Paste the output into Hermes and click **Allow** when Chrome prompts to approve the remote debugging connection.

## Useful Commands

```bash
# View logs
docker compose logs -f gateway

# Pull latest image and restart
docker compose pull && docker compose up -d

# Stop services
docker compose down
```
