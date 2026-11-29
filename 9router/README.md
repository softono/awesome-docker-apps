# 9Router

Free AI coding gateway. Routes Claude Code, Codex, Cursor, Cline, Copilot requests to 40+ LLM providers with auto-fallback and token savings.

- **Documentation**: https://github.com/decolua/9router
- **Category**: `ai`
- **Tags**: ai, gateway, routing, coding, llm, providers

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh 9router
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 9router
   ```

2. **Start the service:**
   ```bash
   cd 9router
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `9router` | `decolua/9router:0.5.116` | `127.0.0.1:20128:20128` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_PASSWORD_PASSWORD` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_64_JWTSECRET` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `SERVICE_PASSWORD_KEYSECRET` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_HEX_64_HMACSALT` | `generate_random_key:hex\|64` | Auto-generated 64-character hex key. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
