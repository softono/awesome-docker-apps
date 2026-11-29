# Forgejo

Forgejo is a self-hosted lightweight software forge. Easy to install and low maintenance, it just does the job.

- **Documentation**: https://forgejo.org/docs
- **Category**: `git`
- **Tags**: version control, collaboration, code, hosting, lightweight

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh forgejo
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 forgejo
   ```

2. **Start the service:**
   ```bash
   cd forgejo
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `forgejo` | `codeberg.org/forgejo/forgejo:17` | `${FORGEJO_SSH_PORT:-22222}:22` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_FORGEJO` | `http://127.0.0.1:3000` | Public/local URL for the service. |
| `FORGEJO__migrations__ALLOWED_DOMAINS` | ``(empty)`` | Required configuration value (set before starting). |
| `FORGEJO__migrations__ALLOW_LOCALNETWORKS` | `false` | Default: `false`. |
| `SERVICE_FQDN_FORGEJO` | `localhost` | Domain/hostname for the service. |
| `FORGEJO_SSH_PORT` | `22222` | Default: `22222`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
