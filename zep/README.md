# Zep

Zep enhances your AI agent's knowledge through continuous learning from user interactions, enabling personalized experiences and improved accuracy.

- **Documentation**: https://help.getzep.com/concepts
- **Category**: `ai`
- **Tags**: lowcode, nocode, ai, llm, openai, anthropic, machine-learning, rag, agents, chatbot, api, team, bot, flows, memory

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir zep && cd zep
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/zep/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/zep/.env.example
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
| `postgres` | `ghcr.io/getzep/postgres:postgres-15` | `127.0.0.1:8000:8000` |
| `nlp` | `ghcr.io/getzep/zep-nlp-server:0.4` | `-` |
| `zep` | `ghcr.io/getzep/zep:0.27.2` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `OPENAI_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_PASSWORD_AUTHSECRET` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `ZEP_SERVER_WEB_ENABLED` | `false` | Default: `false`. |
| `EXTRACTORS_DOCUMENTS_EMBEDDINGS_SERVICE` | `openai` | Default: `openai`. |
| `EXTRACTORS_DOCUMENTS_EMBEDDINGS_DIMENSIONS` | `1536` | Default: `1536`. |
| `EXTRACTORS_MESSAGES_EMBEDDINGS_SERVICE` | `openai` | Default: `openai`. |
| `EXTRACTORS_MESSAGES_EMBEDDINGS_DIMENSIONS` | `1536` | Default: `1536`. |
| `EXTRACTORS_MESSAGES_SUMMARIZER_EMBEDDINGS_SERVICE` | `openai` | Default: `openai`. |
| `EXTRACTORS_MESSAGES_SUMMARIZER_EMBEDDINGS_DIMENSIONS` | `1536` | Default: `1536`. |

## Included Files

- `config.yaml`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
