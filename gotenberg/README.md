# Gotenberg

Gotenberg is a Docker-powered stateless API for PDF files.

- **Documentation**: https://gotenberg.dev/docs/getting-started/introduction
- **Category**: `devtools`
- **Tags**: api,backend,pdf,tool

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh gotenberg
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 gotenberg
   ```

2. **Start the service:**
   ```bash
   cd gotenberg
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `gotenberg` | `gotenberg/gotenberg:9.5.1` | `127.0.0.1:3000:3000` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_GOTENBERG` | `admin` | Default username. |
| `SERVICE_PASSWORD_GOTENBERG` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
