# Hermes Agent

Hermes Agent - autonomous AI agent with persistent memory, scheduling, and built-in web dashboard.

- **Documentation**: https://github.com/NousResearch/hermes-agent
- **Category**: `ai`
- **Tags**: ai, agent, llm, chatbot, hermes, openrouter, anthropic, openai

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir hermes-agent && cd hermes-agent
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/hermes-agent/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/hermes-agent/.env.example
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
| `hermes-agent` | `nousresearch/hermes-agent:v2026.9.24` | `127.0.0.1:9119:9119` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_HERMESAGENT` | `admin` | Default username. |
| `SERVICE_PASSWORD_HERMESAGENT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_BASE64_64_HERMESAGENT` | `generate_random_key:base64\|64` | Auto-generated 64-byte base64 secret. |
| `HERMES_ENABLE_PROJECT_PLUGINS` | `true` | Default: `true`. |
| `HERMES_ALLOW_PRIVATE_URLS` | `false` | Default: `false`. |
| `FIRECRAWL_API_KEY` | ``(empty)`` | Optional configuration value. |
| `FIRECRAWL_API_URL` | `https://api.firecrawl.dev` | Default: `https://api.firecrawl.dev`. |
| `OPENROUTER_API_KEY` | ``(empty)`` | Optional configuration value. |
| `ANTHROPIC_API_KEY` | ``(empty)`` | Optional configuration value. |
| `OPENAI_API_KEY` | ``(empty)`` | Optional configuration value. |
| `GOOGLE_API_KEY` | ``(empty)`` | Optional configuration value. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
