# Spacebot

An agentic AI system with specialized processes for thinking, working, and remembering.

- **Documentation**: https://docs.spacebot.sh/docker
- **Category**: `ai`
- **Tags**: ai, agent, anthropic, openai, discord, slack, llm, agentic

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh spacebot
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 spacebot
   ```

2. **Start the service:**
   ```bash
   cd spacebot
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
