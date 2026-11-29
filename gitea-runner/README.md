# Gitea Runner

Gitea Actions runner for docker

- **Documentation**: https://github.com/go-gitea/gitea
- **Category**: `devtools`
- **Tags**: gitea,actions,runner,docker

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh gitea-runner
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 gitea-runner
   ```

2. **Start the service:**
   ```bash
   cd gitea-runner
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `runner` | `docker.io/gitea/runner:6.0.0` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `GITEA_INSTANCE_URL` | ``(empty)`` | Required configuration value (set before starting). |
| `GITEA_RUNNER_REGISTRATION_TOKEN` | ``(empty)`` | Required configuration value (set before starting). |
| `GITEA_RUNNER_NAME` | `gitea-runner` | Default: `gitea-runner`. |
| `GITEA_RUNNER_LABELS` | `ubuntu-latest:docker://node:22` | Default: `ubuntu-latest:docker://node:22`. |
| `GITEA_TOKEN` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
