# Marimo

An open-source reactive notebook for Python — reproducible, git-friendly, SQL built-in, executable as a script, and shareable as an app.

- **Documentation**: https://marimo.io/
- **Category**: `devtools`
- **Tags**: notebook, python, data, analysis

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh marimo
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 marimo
   ```

2. **Start the service:**
   ```bash
   cd marimo
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `marimo` | `ghcr.io/marimo-team/marimo:0.25.2-sql` | `127.0.0.1:8080:8080` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_PASSWORD_MARIMO` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
