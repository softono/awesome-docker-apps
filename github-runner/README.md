# Github Runner

A GitHub Actions runner for Docker

- **Documentation**: https://github.com/myoung34/docker-github-actions-runner/wiki/Usage
- **Category**: `devtools`
- **Tags**: github,actions,runner,docker

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir github-runner && cd github-runner
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/github-runner/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/github-runner/.env.example
   ```

2. **Configure `.env`:**
   ```bash
   cp .env.example .env
   ```
   Open `.env` and customize domains, ports, or credentials. If the file contains any `generate_random_key:<type>|<length>` placeholders, replace them with your own secure random values (for example using `openssl rand -hex 16`).

3. **Start the service:**
   ```bash
   docker compose up -d
   ```

### Method 2: Clone the Full Repository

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
