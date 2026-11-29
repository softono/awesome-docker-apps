# Classroomio

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Open-source LMS to build and teach courses with lessons, quizzes, certificates, student management, and an AI tutor.

- **Documentation**: https://classroomio.com/docs/self-hosted/coolify
- **Category**: `lms`
- **Tags**: lms, education, courses, teaching, e-learning

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh classroomio
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 classroomio
   ```

2. **Start the service:**
   ```bash
   cd classroomio
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `postgres` | `postgres:16-alpine` | `127.0.0.1:3082:3082` |
| `redis` | `redis:7-alpine` | `-` |
| `storage` | `chrislusf/seaweedfs:4.48` | `-` |
| `storage-init` | `chrislusf/seaweedfs:4.48` | `-` |
| `api` | `classroomio/api:${CIO_VERSION:-1.0.0}` | `-` |
| `dashboard` | `classroomio/dashboard:${CIO_VERSION:-1.0.0}` | `-` |
| `jobs` | `classroomio/jobs:${CIO_VERSION:-1.0.0}` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `POSTGRES_DB` | `classroomio` | Default: `classroomio`. |
| `CIO_VERSION` | `1.0.0` | Default: `1.0.0`. |
| `WEBHOOK_ALLOW_PRIVATE_NETWORKS` | `false` | Default: `false`. |
| `SMTP_HOST` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_PORT` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_USER` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_PASSWORD` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_SENDER` | ``(empty)`` | Required configuration value (set before starting). |
| `OPENAI_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `CIO_TELEMETRY_DISABLED` | ``(empty)`` | Optional configuration value. |
| `LICENSE_KEY` | ``(empty)`` | Optional configuration value. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
