# Sessy

Email observability platform for monitoring and analyzing email systems.

- **Documentation**: https://github.com/marckohlbrugge/sessy/blob/main/docs/docker-deployment.md
- **Category**: `monitoring`
- **Tags**: email, observability, monitoring, analytics

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh sessy
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 sessy
   ```

2. **Start the service:**
   ```bash
   cd sessy
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `sessy` | `ghcr.io/marckohlbrugge/sessy:main` | `127.0.0.1:80:80` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
