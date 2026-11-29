# Open WebUI

Docker Compose setup for [Open WebUI](https://docs.openwebui.com/) (`ghcr.io/open-webui/open-webui`), configured to connect to an OpenAI-compatible API endpoint with Ollama disabled.

## Prerequisites

- Docker and Docker Compose

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir openwebui && cd openwebui
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/openwebui/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/openwebui/.env.example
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

| Service | Container | Purpose |
| --- | --- | --- |
| `open-webui` | `open-webui` | Open WebUI chat interface (`:8090`) |

## Documentation

### Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `WEBUI_NAME` | `AiChat` | Display name shown in the Open WebUI interface. |
| `WEBUI_URL` | `https://aichat.example.com` | Public URL of the Open WebUI instance. |
| `OPEN_WEBUI_PORT` | `8090` | Host port mapped to container port `8080`. |
| `WEBUI_SECRET_KEY` | Generated (`base64\|32`) | Secret key used for session and token signing. |
| `OPENAI_API_BASE_URL` | `https://api.openai.com/v1` | Base URL for the OpenAI-compatible backend API (e.g. 9Router, LiteLLM, or OpenAI). |
| `OPENAI_API_KEY` | `change_me` | API key for the OpenAI-compatible backend. |
| `WEBUI_DOCKER_TAG` | *(must be set in `.env`)* | Image tag for `ghcr.io/open-webui/open-webui` (for example, `main`). |

### `compose.yml` Parameters

- **`open-webui` service (`open-webui`)**:
  - `image`: Uses `ghcr.io/open-webui/open-webui:${WEBUI_DOCKER_TAG}` with `restart: unless-stopped`.
  - `ports`: Publishes `${OPEN_WEBUI_PORT}:8080`.
  - `env_file` & `environment`: Loads `.env`, disables Ollama (`ENABLE_OLLAMA_API=false`), enables OpenAI-compatible API (`ENABLE_OPENAI_API=true`), and enables authentication and user signups (`WEBUI_AUTH=true`, `ENABLE_SIGNUP=true`, `DEFAULT_USER_ROLE=user`).
  - `volumes`: Uses named volume `open-webui-data:/app/backend/data` for persistent users, chats, and settings.
  - `extra_hosts`: Maps `host.docker.internal` to `host-gateway` so the container can reach host-local APIs.

## Useful Commands

```bash
# View logs
docker compose logs -f open-webui

# Stop services
docker compose down
```
