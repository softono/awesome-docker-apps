# Sonarqube

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

SonarQube is a self-managed, automatic code review tool that systematically helps you deliver Clean Code

- **Documentation**: https://hub.docker.com/_/sonarqube/
- **Category**: `productivity`
- **Tags**: sonarqube, code-review, clean-code, quality, code-quality, code-analysis, code-smells, code-coverage, code-security

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh sonarqube
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 sonarqube
   ```

2. **Start the service:**
   ```bash
   cd sonarqube
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `sonarqube` | `sonarqube:26.11.0.134175-community` | `127.0.0.1:9000:9000` |
| `postgresql` | `postgres:17-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `POSTGRES_DB` | `sonar` | Default: `sonar`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
