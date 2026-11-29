# Classroomio

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Open-source LMS to build and teach courses with lessons, quizzes, certificates, student management, and an AI tutor.

- **Documentation**: https://classroomio.com/docs/self-hosted/coolify
- **Category**: `lms`
- **Tags**: lms, education, courses, teaching, e-learning

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir classroomio-main && cd classroomio-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/classroomio-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/classroomio-main/.env.example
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
