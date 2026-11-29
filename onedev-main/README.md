# Onedev

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Git server with CI/CD, kanban, and packages. Seamless integration. Unparalleled experience.

- **Documentation**: https://docs.onedev.io/
- **Category**: `git`
- **Tags**: git, scm, ci, cd, kanban, packages, devops, collaboration, code, repository, management

## Getting Started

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
