# Heyform

Allows anyone to create engaging conversational forms for surveys, questionnaires, quizzes, and polls. No coding skills required.

- **Documentation**: https://docs.heyform.net/open-source/self-hosting
- **Category**: `productivity`
- **Tags**: form, builder, forms, survey, quiz, open source, self-hosted, docker

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir heyform && cd heyform
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/heyform/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/heyform/.env.example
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
   ./scripts/setup.sh heyform
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 heyform
   ```

2. **Start the service:**
   ```bash
   cd heyform
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `heyform` | `heyform/community-edition:v3.0.6` | `127.0.0.1:9157:9157` |
| `mongo` | `percona/percona-server-mongodb:8.3.13` | `-` |
| `keydb` | `eqalpha/keydb:latest` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_HEYFORM` | `http://127.0.0.1:9157` | Public/local URL for the service. |
| `SERVICE_BASE64_64_SESSION` | `generate_random_key:base64\|64` | Auto-generated 64-byte base64 secret. |
| `SERVICE_BASE64_64_FORM` | `generate_random_key:base64\|64` | Auto-generated 64-byte base64 secret. |
| `SERVICE_PASSWORD_KEYDB` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
