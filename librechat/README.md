# Librechat

Self-hosted, powerful, and privacy-focused chat UI for multiple AI models

- **Documentation**: https://docs.librechat.ai/install/configuration/dotenv.html
- **Category**: `ai`
- **Tags**: ai,chat,gpt,claude,palm,openai,azure,huggingface,anthropic,ollama,llm

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir librechat && cd librechat
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/librechat/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/librechat/.env.example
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
| `librechat` | `ghcr.io/danny-avila/librechat-dev-api:6ecd1b510faaa593ad954fb6276c18e5f12a8e53` | `127.0.0.1:3080:3080` |
| `mongodb` | `mongo:8` | `-` |
| `meilisearch` | `getmeili/meilisearch:v1.35.1` | `-` |
| `vectordb` | `ankane/pgvector:v0.5.1` | `-` |
| `rag-api` | `ghcr.io/danny-avila/librechat-rag-api-dev-lite:v0.9.0` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_LIBRECHAT` | `http://127.0.0.1:3080` | Public/local URL for the service. |
| `SERVICE_USER_MONGO` | `mongo` | Username for mongo. |
| `SERVICE_PASSWORD_MONGO` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_MEILI` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_JWT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_64_JWT` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `APP_TITLE` | `LibreChat` | Default: `LibreChat`. |
| `ALLOW_EMAIL_LOGIN` | `true` | Default: `true`. |
| `ALLOW_REGISTRATION` | `true` | Default: `true`. |
| `ALLOW_SOCIAL_LOGIN` | `false` | Default: `false`. |
| `ALLOW_SOCIAL_REGISTRATION` | `false` | Default: `false`. |
| `ALLOW_PASSWORD_RESET` | `false` | Default: `false`. |
| `ALLOW_UNVERIFIED_EMAIL_LOGIN` | `true` | Default: `true`. |
| `SERVICE_PASSWORD_64_CREDS` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `SERVICE_PASSWORD_CREDS` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_ANTHROPIC_API_KEY` | `user_provided` | Default: `user_provided`. |
| `SERVICE_GOOGLE_API_KEY` | `user_provided` | Default: `user_provided`. |
| `SERVICE_OPENAI_API_KEY` | `user_provided` | Default: `user_provided`. |
| `SERVICE_ASSISTANTS_API_KEY` | `user_provided` | Default: `user_provided`. |
| `DEBUG_LOGGING` | `false` | Default: `false`. |
| `DEBUG_OPENAI` | `false` | Default: `false`. |
| `NO_INDEX` | `true` | Default: `true`. |
| `MEILI_NO_ANALYTICS` | `false` | Default: `false`. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Included Files

- `librechat.yaml`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
