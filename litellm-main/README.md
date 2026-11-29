# Litellm

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Call all LLM APIs using the OpenAI format. Use Bedrock, Azure, OpenAI, Cohere, Anthropic, Ollama, Sagemaker, HuggingFace, Replicate, Groq (100+ LLMs)

- **Documentation**: https://docs.litellm.ai
- **Category**: `ai`
- **Tags**: ai, qdrant, weaviate, langchain, openai, gpt, llm, lmops, anthropic, cohere, ollama, sagemaker, huggingface, replicate, groq

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir litellm-main && cd litellm-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/litellm-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/litellm-main/.env.example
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
| `litellm` | `ghcr.io/berriai/litellm-database:1.109.1` | `127.0.0.1:4000:4000` |
| `postgres` | `postgres:16-alpine` | `-` |
| `redis` | `redis:7-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `LITELLM_LOG` | `ERROR` | Default: `ERROR`. |
| `LITELLM_MODE` | `PRODUCTION` | Default: `PRODUCTION`. |
| `SERVICE_PASSWORD_MASTERKEY` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_SALTKEY` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_USER_UI` | `admin` | Default username. |
| `SERVICE_PASSWORD_UI` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `litellm` | Default: `litellm`. |
| `REDIS_HOST` | `redis` | Default: `redis`. |
| `REDIS_PORT` | `6379` | Default: `6379`. |
| `OPENAI_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `OPENAI_API_BASE` | ``(empty)`` | Required configuration value (set before starting). |
| `ANTHROPIC_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `ANTHROPIC_API_BASE` | ``(empty)`` | Required configuration value (set before starting). |
| `VOYAGE_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `VOYAGE_API_BASE` | ``(empty)`` | Required configuration value (set before starting). |
| `STORE_MODEL_IN_DB` | `True` | Default: `True`. |

## Included Files

- `litellm-config.yaml`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
