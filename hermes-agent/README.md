# Hermes Agent

Hermes Agent - autonomous AI agent with persistent memory, scheduling, and built-in web dashboard.

- **Documentation**: https://github.com/NousResearch/hermes-agent
- **Category**: `ai`
- **Tags**: ai, agent, llm, chatbot, hermes, openrouter, anthropic, openai

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh hermes-agent
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 hermes-agent
   ```

2. **Start the service:**
   ```bash
   cd hermes-agent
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
