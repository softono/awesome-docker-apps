# Lobe Chat

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first.

LobeHub (formerly Lobe Chat) is an open-source AI chat and agent workspace for many model providers.

- **Documentation**: https://lobehub.com/docs/self-hosting/platform/docker-compose
- **Category**: `ai`
- **Tags**: ai, chat, openai, llm, chatbot, agent, lobehub

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir lobe-chat-main && cd lobe-chat-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/lobe-chat-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/lobe-chat-main/.env.example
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
   ./scripts/setup.sh lobe-chat
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 lobe-chat
   ```

2. **Start the service:**
   ```bash
   cd lobe-chat
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `lobe-chat` | `lobehub/lobehub:2.3.3` | `127.0.0.1:3210:3210` |
| `postgresql` | `paradedb/paradedb:0.26.7-pg17` | `-` |
| `redis` | `redis:8.10.3-alpine` | `-` |
| `rustfs` | `rustfs/rustfs:1.0.6` | `-` |
| `rustfs-init` | `rustfs/rc:v0.1.37` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_LOBECHAT` | `http://127.0.0.1:3210` | Public/local URL for the service. |
| `SERVICE_REALBASE64_32_KEYVAULTS` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |
| `SERVICE_REALBASE64_32_AUTH` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `lobechat` | Default: `lobechat`. |
| `SERVICE_URL_RUSTFS` | `http://127.0.0.1:3210` | Public/local URL for the service. |
| `S3_BUCKET` | `lobe` | Default: `lobe`. |
| `SERVICE_USER_RUSTFS` | `admin` | Default username. |
| `SERVICE_PASSWORD_RUSTFS` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `OPENAI_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `OPENAI_BASE_URL` | `https://api.openai.com/v1` | Default: `https://api.openai.com/v1`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
