# Supertokens With Postgresql

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

An open-source authentication solution that simplifies the implementation of secure user authentication and session management for web and mobile applications.

- **Documentation**: https://supertokens.com/docs/guides
- **Category**: `auth`
- **Tags**: supertokens,login,authentication,authorization,oauth,user-management,session-management,access-control,otp,magic-link,passwordless

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh supertokens-with-postgresql
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 supertokens-with-postgresql
   ```

2. **Start the service:**
   ```bash
   cd supertokens-with-postgresql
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
