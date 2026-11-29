# Labelstudio

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Label Studio is a multi-type data labeling and annotation tool with standardized output format

- **Documentation**: https://labelstud.io/guide/
- **Category**: `ai`
- **Tags**: workflow, orchestration, data-pipeline, python, labelstudio, ai, elasticsearch, datasets, data, machine-learning, data-science, nlp, images, vision

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir labelstudio-main && cd labelstudio-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/labelstudio-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/labelstudio-main/.env.example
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
| `labelstudio` | `heartexlabs/label-studio:1.23.2` | `127.0.0.1:8080:8080` |
| `postgres` | `postgres:17-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_LABELSTUDIO` | `http://127.0.0.1:8080` | Public/local URL for the service. |
| `EXPERIMENTAL_FEATURES` | `false` | Default: `false`. |
| `DJANGO_DB` | `default` | Default: `default`. |
| `POSTGRES_DB` | `labelstudio` | Default: `labelstudio`. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SSRF_PROTECTION_ENABLED` | `true` | Default: `true`. |
| `LABEL_STUDIO_DISABLE_SIGNUP_WITHOUT_LINK` | `true` | Default: `true`. |
| `DATA_UPLOAD_MAX_NUMBER_FILES` | `10000` | Default: `10000`. |
| `LABEL_STUDIO_USERNAME` | `admin@example.com` | Default: `admin@example.com`. |
| `SERVICE_PASSWORD_LABELSTUDIO` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
