# Flipt

Flipt is a fully managed feature flag solution that enables you to keep your feature flags and remote config next to your code in Git.

- **Documentation**: https://docs.flipt.io/cloud/overview
- **Category**: `backend`
- **Tags**: feature flags,devops, CI, CD

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh flipt
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 flipt
   ```

2. **Start the service:**
   ```bash
   cd flipt
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `flipt` | `docker.flipt.io/flipt/flipt:v1.62.0` | `127.0.0.1:8080:8080` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
