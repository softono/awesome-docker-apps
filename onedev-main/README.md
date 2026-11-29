# Onedev

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Git server with CI/CD, kanban, and packages. Seamless integration. Unparalleled experience.

- **Documentation**: https://docs.onedev.io/
- **Category**: `git`
- **Tags**: git, scm, ci, cd, kanban, packages, devops, collaboration, code, repository, management

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir onedev-main && cd onedev-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/onedev-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/onedev-main/.env.example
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
   ./scripts/setup.sh onedev
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 onedev
   ```

2. **Start the service:**
   ```bash
   cd onedev
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `onedev` | `1dev/server:17.2.0` | `127.0.0.1:6610:6610` |
| `postgres` | `postgres:16-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `POSTGRESQL_DATABASE` | `onedev` | Default: `onedev`. |
| `SERVICE_USER_DATABASE` | `admin` | Default username. |
| `SERVICE_PASSWORD_64_DATABASE` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `SERVICE_USER_ONEDEV` | `admin` | Default username. |
| `SERVICE_PASSWORD_ONEDEV` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `ONEDEV_EMAIL` | `mail@example.com` | Default: `mail@example.com`. |
| `SERVICE_URL_ONEDEV` | `http://127.0.0.1:6610` | Public/local URL for the service. |
| `SSH_ROOT_URL` | `ssh://changeme:22` | Default: `ssh://changeme:22`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
