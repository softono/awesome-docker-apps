# Sonarqube

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

SonarQube is a self-managed, automatic code review tool that systematically helps you deliver Clean Code

- **Documentation**: https://hub.docker.com/_/sonarqube/
- **Category**: `productivity`
- **Tags**: sonarqube, code-review, clean-code, quality, code-quality, code-analysis, code-smells, code-coverage, code-security

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir sonarqube-main && cd sonarqube-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/sonarqube-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/sonarqube-main/.env.example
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
