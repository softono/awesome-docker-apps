# Supertokens With Postgresql

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

An open-source authentication solution that simplifies the implementation of secure user authentication and session management for web and mobile applications.

- **Documentation**: https://supertokens.com/docs/guides
- **Category**: `auth`
- **Tags**: supertokens,login,authentication,authorization,oauth,user-management,session-management,access-control,otp,magic-link,passwordless

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir supertokens-with-postgresql-main && cd supertokens-with-postgresql-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/supertokens-with-postgresql-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/supertokens-with-postgresql-main/.env.example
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
| `supertokens` | `registry.supertokens.io/supertokens/supertokens-postgresql:12.5.0` | `127.0.0.1:3567:3567` |
| `postgres` | `postgres:16` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `API_KEYS` | ``(empty)`` | Optional configuration value. |
| `POSTGRES_DB` | `supertokens` | Default: `supertokens`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
