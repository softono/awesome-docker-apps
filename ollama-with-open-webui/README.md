# Ollama With Open Webui

Ollama with Open Web UI integrates AI model deployment with a user-friendly interface.

- **Documentation**: https://docs.openwebui.com
- **Category**: `ai`
- **Tags**: ollama,ai,models,deployment,open-web-ui,integration

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh ollama-with-open-webui
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 ollama-with-open-webui
   ```

2. **Start the service:**
   ```bash
   cd ollama-with-open-webui
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `ollama-api` | `ollama/ollama:0.40.16` | `-` |
| `open-webui` | `ghcr.io/open-webui/open-webui:v0.13.3` | `127.0.0.1:8080:8080` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
