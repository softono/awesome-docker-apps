# Github Runner

A GitHub Actions runner for Docker

- **Documentation**: https://github.com/myoung34/docker-github-actions-runner/wiki/Usage
- **Category**: `devtools`
- **Tags**: github,actions,runner,docker

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh github-runner
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 github-runner
   ```

2. **Start the service:**
   ```bash
   cd github-runner
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `runner` | `myoung34/github-runner:latest` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `REPO_URL` | ``(empty)`` | Required configuration value (set before starting). |
| `RUNNER_NAME_PREFIX` | `coolify-runner` | Default: `coolify-runner`. |
| `RUNNER_NAME_SUFFIX` | `false` | Default: `false`. |
| `ACCESS_TOKEN` | ``(empty)`` | Required configuration value (set before starting). |
| `RUNNER_SCOPE` | `repo` | Default: `repo`. |
| `LABELS` | `default` | Default: `default`. |
| `ORG_NAME` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
