# LiteLLM

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Docker Compose setup for [LiteLLM Proxy](https://docs.litellm.ai/) (`ghcr.io/berriai/litellm:main-stable`), configured to use the shared `postgres` container and a local `config.yaml`.

## Prerequisites

- Docker and Docker Compose
- The `postgres` stack running (creating the external `postgres` Docker network and PostgreSQL instance)

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir lightllm-main && cd lightllm-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/lightllm-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/lightllm-main/.env.example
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
| `litellm` | — (Compose-generated) | LiteLLM AI proxy & Admin UI (`127.0.0.1:4000`) |

## Documentation

### Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `LITELLM_MASTER_KEY` | Generated (`alnum\|32`) | Master key for authenticating LiteLLM proxy API and admin requests. |
| `UI_USERNAME` | `admin` | Username for the LiteLLM Admin UI. |
| `UI_PASSWORD` | Generated (`alnum\|32`) | Password for the LiteLLM Admin UI. |
| `DATABASE_URL` | `postgresql://litellm_user:...@postgres:5432/litellm` | PostgreSQL connection string pointing to the `postgres` container. |
| `OPENAI_API_KEY` | *(empty)* | OpenAI API key (if routing to OpenAI models). |
| `STORE_MODEL_IN_DB` | `True` | Stores model configurations in PostgreSQL. |
| `ENABLE_SPEND_LOGS` | `True` | Enables spend and usage logging. |
| `ENABLE_PROMETHEUS_METRICS` | `True` | Enables Prometheus metrics endpoint. |
| `LITELLM_LOG` | `INFO` | Log verbosity level. |
| `JSON_LOGS` | `True` | Outputs structured JSON logs. |
| `REQUEST_TIMEOUT` | `600` | Request timeout in seconds. |
| `MAX_RETRIES` | `3` | Maximum retry attempts for failed upstream requests. |
| `ROUTER_STRATEGY` | `fallback` | Routing strategy used by LiteLLM. |
| `DISABLE_ADMIN_UI` | `False` | Keeps the Admin UI enabled when `False`. |

### `compose.yml` Parameters

- **`litellm` service**:
  - `image`: Uses `ghcr.io/berriai/litellm:main-stable`.
  - `ports`: Publishes `127.0.0.1:4000:4000` so the proxy/UI is only accessible on localhost.
  - `env_file`: Loads `.env`.
  - `volumes`: Mounts `./config.yaml:/app/config.yaml:ro` as read-only configuration.
  - `command`: Runs `--config=/app/config.yaml --port=4000`.
  - `networks`: Joins `default` and the external `postgres` network.

## Useful Commands

```bash
# View logs
docker compose logs -f litellm

# Stop services
docker compose down
```
