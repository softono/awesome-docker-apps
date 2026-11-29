# Documenso

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Document signing, finally open source

- **Documentation**: https://docs.documenso.com/
- **Category**: `productivity`
- **Tags**: signing, opensource, document, pdf, e-signature, digital-signature, document-signing, pdf-signing, docusign

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir documenso-main && cd documenso-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/documenso-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/documenso-main/.env.example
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
| `documenso` | `documenso/documenso:v2.22.0` | `127.0.0.1:3000:3000` |
| `database` | `postgres:17` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_DOCUMENSO` | `http://127.0.0.1:3000` | Public/local URL for the service. |
| `SERVICE_BASE64_AUTHSECRET` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |
| `SERVICE_BASE64_ENCRYPTIONKEY` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |
| `SERVICE_BASE64_SECONDARYENCRYPTIONKEY` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |
| `NEXT_PRIVATE_RESEND_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `NEXT_PRIVATE_SMTP_TRANSPORT` | ``(empty)`` | Required configuration value (set before starting). |
| `NEXT_PRIVATE_SMTP_HOST` | ``(empty)`` | Required configuration value (set before starting). |
| `NEXT_PRIVATE_SMTP_PORT` | ``(empty)`` | Required configuration value (set before starting). |
| `NEXT_PRIVATE_SMTP_USERNAME` | ``(empty)`` | Required configuration value (set before starting). |
| `NEXT_PRIVATE_SMTP_PASSWORD` | ``(empty)`` | Required configuration value (set before starting). |
| `NEXT_PRIVATE_SMTP_FROM_NAME` | ``(empty)`` | Required configuration value (set before starting). |
| `NEXT_PRIVATE_SMTP_FROM_ADDRESS` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `documenso-db` | Default: `documenso-db`. |
| `SERVICE_PASSWORD_DOCUMENSO` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `CERT_VALID_DAYS` | `365` | Default: `365`. |
| `CERT_INFO_COUNTRY_NAME` | `DO` | Default: `DO`. |
| `CERT_INFO_STATE_OR_PROVIDENCE` | `Santiago` | Default: `Santiago`. |
| `CERT_INFO_LOCALITY_NAME` | `Santiago` | Default: `Santiago`. |
| `CERT_INFO_ORGANIZATION_NAME` | `Example INC` | Default: `Example INC`. |
| `CERT_INFO_ORGANIZATIONAL_UNIT` | `IT Department` | Default: `IT Department`. |
| `CERT_INFO_EMAIL` | `example@gmail.com` | Default: `example@gmail.com`. |
| `DISABLE_LOGIN` | `false` | Default: `false`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
