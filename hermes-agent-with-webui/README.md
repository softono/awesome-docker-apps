# Hermes Agent With Webui

Hermes Agent - autonomous AI agent with persistent memory, scheduling, and a self-hosted web chat UI.

- **Documentation**: https://github.com/nesquena/hermes-webui
- **Category**: `ai`
- **Tags**: ai, agent, llm, chatbot, hermes, openrouter, anthropic, openai

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh hermes-agent-with-webui
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 hermes-agent-with-webui
   ```

2. **Start the service:**
   ```bash
   cd hermes-agent-with-webui
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `hermes-agent` | `nousresearch/hermes-agent:v2026.9.24` | `127.0.0.1:8787:8787` |
| `hermes-webui` | `ghcr.io/nesquena/hermes-webui:0.52.695` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `HERMES_ENABLE_PROJECT_PLUGINS` | `true` | Default: `true`. |
| `HERMES_OPTIONAL_SKILLS` | ``(empty)`` | Optional configuration value. |
| `HERMES_ALLOW_PRIVATE_URLS` | `false` | Default: `false`. |
| `FIRECRAWL_API_KEY` | ``(empty)`` | Optional configuration value. |
| `FIRECRAWL_API_URL` | `https://api.firecrawl.dev` | Default: `https://api.firecrawl.dev`. |
| `OPENROUTER_API_KEY` | ``(empty)`` | Optional configuration value. |
| `ANTHROPIC_API_KEY` | ``(empty)`` | Optional configuration value. |
| `OPENAI_API_KEY` | ``(empty)`` | Optional configuration value. |
| `GOOGLE_API_KEY` | ``(empty)`` | Optional configuration value. |
| `SERVICE_PASSWORD_64_HERMESAPI` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `SERVICE_USER_HERMESWEBUI` | `admin` | Default username. |
| `SERVICE_PASSWORD_HERMESWEBUI` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
