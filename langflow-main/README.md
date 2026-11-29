# Langflow

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Langflow is an open-source, Python-based, customizable framework for building AI applications.

- **Documentation**: https://docs.langflow.org
- **Category**: `ai`
- **Tags**: langflow, ai, openai, gpt, llm, workflow, automation, open source, low code

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh langflow
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 langflow
   ```

2. **Start the service:**
   ```bash
   cd langflow
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `langflow` | `langflowai/langflow:1.13.2` | `127.0.0.1:7860:7860` |
| `postgres` | `postgres:18-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `LANGFLOW_AUTO_LOGIN` | `false` | Default: `false`. |
| `POSTGRES_DB` | `langflow-db` | Default: `langflow-db`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
