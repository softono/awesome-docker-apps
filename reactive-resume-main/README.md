# Reactive Resume

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

A one-of-a-kind resume builder that keeps your privacy in mind.

- **Documentation**: https://docs.rxresu.me/self-hosting/docker
- **Category**: `productivity`
- **Tags**: reactive-resume,resume-builder,open-source,2fa

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh reactive-resume
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 reactive-resume
   ```

2. **Start the service:**
   ```bash
   cd reactive-resume
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `reactive-resume` | `amruthpillai/reactive-resume:v6` | `127.0.0.1:3000:3000` |
| `postgres` | `postgres:18-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_REACTIVERESUME` | `http://127.0.0.1:3000` | Public/local URL for the service. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `reactive_resume` | Default: `reactive_resume`. |
| `SERVICE_PASSWORD_64_AUTHSECRET` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `SERVICE_PASSWORD_64_ENCRYPTIONSECRET` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `FLAG_DISABLE_SIGNUPS` | `false` | Default: `false`. |
| `FLAG_DISABLE_EMAIL_AUTH` | `false` | Default: `false`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
