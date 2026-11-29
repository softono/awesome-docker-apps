# Openclaw

AI-powered coding assistant with multi-provider support and browser automation.

- **Documentation**: https://coolify.io/docs/services/openclaw
- **Category**: `ai`
- **Tags**: ai, coding, assistant, llm, anthropic, openai, automation

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir openclaw && cd openclaw
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/openclaw/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/openclaw/.env.example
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
| `openclaw` | `coollabsio/openclaw:2026.11.3` | `127.0.0.1:8080:8080` |
| `browser` | `coollabsio/openclaw-browser:0.3.0` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `ANTHROPIC_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `OPENAI_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `OPENROUTER_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `GEMINI_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `XAI_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `GROQ_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `MISTRAL_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `CEREBRAS_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `VENICE_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `MOONSHOT_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `KIMI_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `MINIMAX_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `ZAI_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `AI_GATEWAY_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `OPENCODE_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `SYNTHETIC_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `COPILOT_GITHUB_TOKEN` | ``(empty)`` | Required configuration value (set before starting). |
| `XIAOMI_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `OPENCLAW_PRIMARY_MODEL` | ``(empty)`` | Required configuration value (set before starting). |
| `DEEPGRAM_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `AWS_ACCESS_KEY_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `AWS_SECRET_ACCESS_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `AWS_REGION` | `us-east-1` | Default: `us-east-1`. |
| `AWS_SESSION_TOKEN` | ``(empty)`` | Required configuration value (set before starting). |
| `BEDROCK_PROVIDER_FILTER` | `anthropic` | Default: `anthropic`. |
| `OLLAMA_BASE_URL` | ``(empty)`` | Required configuration value (set before starting). |
| `OPENCLAW_GATEWAY_BIND` | `loopback` | Default: `loopback`. |
| `BROWSER_DEFAULT_PROFILE` | `openclaw` | Default: `openclaw`. |
| `BROWSER_EVALUATE_ENABLED` | `true` | Default: `true`. |
| `BROWSER_SNAPSHOT_MODE` | `efficient` | Default: `efficient`. |
| `BROWSER_REMOTE_TIMEOUT_MS` | `1500` | Default: `1500`. |
| `BROWSER_REMOTE_HANDSHAKE_TIMEOUT_MS` | `3000` | Default: `3000`. |
| `HOOKS_ENABLED` | `false` | Default: `false`. |
| `HOOKS_PATH` | `/hooks` | Default: `/hooks`. |
| `MOONSHOT_BASE_URL` | `https://api.moonshot.ai/v1` | Default: `https://api.moonshot.ai/v1`. |
| `KIMI_BASE_URL` | `https://api.moonshot.ai/anthropic` | Default: `https://api.moonshot.ai/anthropic`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
