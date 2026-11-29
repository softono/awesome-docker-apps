# Forgejo With Runner With Mariadb

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `mariadb` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Forgejo is a self-hosted lightweight software forge. Easy to install and low maintenance, it just does the job.

- **Documentation**: https://forgejo.org/docs
- **Category**: `git`
- **Tags**: version control, collaboration, code, hosting, lightweight, runner, mariadb, actions, cicd, ci

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir forgejo-with-runner-with-mariadb-main && cd forgejo-with-runner-with-mariadb-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/forgejo-with-runner-with-mariadb-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/forgejo-with-runner-with-mariadb-main/.env.example
   ```

2. **Configure `.env`:**

   **Option A: Automated (Recommended)** — Download and run the setup script to create `.env` and automatically generate secure random values for any `generate_random_key:<type>|<length>` placeholders (`alnum`, `hex`, or `base64`):

   **Linux / macOS / Git Bash:**
   ```bash
   curl -fsSL -o setup.sh https://raw.githubusercontent.com/softono/awesome-docker-apps/main/scripts/setup.sh
   chmod +x setup.sh
   ./setup.sh
   ```

   **Windows (PowerShell):**
   ```powershell
   curl.exe -fsSL -o setup.ps1 https://raw.githubusercontent.com/softono/awesome-docker-apps/main/scripts/setup.ps1
   .\setup.ps1
   ```

   **Option B: Manual** — Copy `.env.example` to `.env` and replace any `generate_random_key:<type>|<length>` placeholders manually (for example using `openssl rand -hex 16`):
   ```bash
   cp .env.example .env
   ```

   Open `.env` and customize any domains, ports, or credentials as needed.

3. **Start the service:**
   ```bash
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `forgejo` | `codeberg.org/forgejo/forgejo:17` | `${FORGEJO_SSH_PORT:-22222}:22` |
| `mariadb` | `mariadb:11` | `-` |
| `docker-in-docker` | `docker:29.9.3` | `-` |
| `runner-register` | `data.forgejo.org/forgejo/runner:13.2.1` | `-` |
| `runner` | `data.forgejo.org/forgejo/runner:13.2.1` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_FORGEJO` | `http://127.0.0.1:3000` | Public/local URL for the service. |
| `FORGEJO__migrations__ALLOWED_DOMAINS` | ``(empty)`` | Required configuration value (set before starting). |
| `FORGEJO__migrations__ALLOW_LOCALNETWORKS` | `false` | Default: `false`. |
| `SERVICE_FQDN_FORGEJO` | `localhost` | Domain/hostname for the service. |
| `FORGEJO_SSH_PORT` | `22222` | Default: `22222`. |
| `MYSQL_DATABASE` | `forgejo` | Default: `forgejo`. |
| `SERVICE_HEX_64_RUNNER` | `generate_random_key:hex\|64` | Auto-generated 64-character hex key. |
| `SERVICE_USER_ADMIN` | `admin` | Default username. |
| `SERVICE_PASSWORD_ADMIN` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `FORGEJO_ADMIN_EMAIL` | `admin@example.com` | Default: `admin@example.com`. |
| `SERVICE_USER_MYSQL` | `mysql` | Username for mysql. |
| `SERVICE_PASSWORD_MYSQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_MYSQLROOT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
