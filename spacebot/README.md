# Spacebot

An agentic AI system with specialized processes for thinking, working, and remembering.

- **Documentation**: https://docs.spacebot.sh/docker
- **Category**: `ai`
- **Tags**: ai, agent, anthropic, openai, discord, slack, llm, agentic

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir spacebot && cd spacebot
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/spacebot/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/spacebot/.env.example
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
| `spacebot` | `ghcr.io/spacedriveapp/spacebot:v0.5.0` | `127.0.0.1:19898:19898` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `ANTHROPIC_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `OPENAI_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `OPENROUTER_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `DISCORD_BOT_TOKEN` | ``(empty)`` | Required configuration value (set before starting). |
| `SLACK_BOT_TOKEN` | ``(empty)`` | Required configuration value (set before starting). |
| `SLACK_APP_TOKEN` | ``(empty)`` | Required configuration value (set before starting). |
| `BRAVE_SEARCH_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `SPACEBOT_CHANNEL_MODEL` | ``(empty)`` | Required configuration value (set before starting). |
| `SPACEBOT_WORKER_MODEL` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
