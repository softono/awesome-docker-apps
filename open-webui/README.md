# Open Webui

User-friendly AI Interface (Supports Ollama, OpenAI API, ...)

- **Documentation**: https://docs.openwebui.com
- **Category**: `ai`
- **Tags**: ai,models,deployment,open-web-ui,integration

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh open-webui
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 open-webui
   ```

2. **Start the service:**
   ```bash
   cd open-webui
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `open-webui` | `ghcr.io/open-webui/open-webui:v0.13.3` | `127.0.0.1:8080:8080` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
