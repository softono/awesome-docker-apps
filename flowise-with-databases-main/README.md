# Flowise With Databases

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Flowise is an open source low-code tool for developers to build customized LLM orchestration flows & AI agents. Also deploys Redis, Postgres and other services.

- **Documentation**: https://docs.flowiseai.com/
- **Category**: `ai`
- **Tags**: lowcode, nocode, ai, llm, openai, anthropic, machine-learning, rag, agents, chatbot, api, team, bot, flows

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh flowise-with-databases
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 flowise-with-databases
   ```

2. **Start the service:**
   ```bash
   cd flowise-with-databases
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `flowise` | `flowiseai/flowise:3.1.3` | `127.0.0.1:3001:3001` |
| `pg-record-manager` | `postgres:16` | `-` |
| `redis-cache` | `redis:7` | `-` |
| `qdrant` | `qdrant/qdrant:v1.20.1` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `DEBUG` | `false` | Default: `false`. |
| `DISABLE_FLOWISE_TELEMETRY` | `true` | Default: `true`. |
| `PORT` | `3001` | Default: `3001`. |
| `SERVICE_USER_FLOWISE` | `admin` | Default username. |
| `SERVICE_PASSWORD_FLOWISE` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `pg-record-manager` | Default: `pg-record-manager`. |
| `SERVICE_PASSWORD_QDRANTAPIKEY` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
