# Gitea

Gitea is a self-hosted, lightweight Git service, offering version control, collaboration, and code hosting.

- **Documentation**: https://docs.gitea.com
- **Category**: `git`
- **Tags**: version control, collaboration, code, hosting, lightweight

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh gitea
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 gitea
   ```

2. **Start the service:**
   ```bash
   cd gitea
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `gitea` | `gitea/gitea:28.4.0` | `1333342` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
