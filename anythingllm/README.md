# Anythingllm

AnythingLLM is the easiest to use, all-in-one AI application that can do RAG, AI Agents, and much more with no code or infrastructure headaches.

- **Documentation**: https://docs.anythingllm.com/installation-docker/overview
- **Category**: `ai`
- **Tags**: lowcode, nocode, llm, openai, anthropic, machine-learning, rag, agents, chatbot, api, team, bot

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir anythingllm && cd anythingllm
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/anythingllm/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/anythingllm/.env.example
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
   ./scripts/setup.sh anythingllm
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 anythingllm
   ```

2. **Start the service:**
   ```bash
   cd anythingllm
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `anything-llm` | `mintplexlabs/anythingllm:1.19.0` | `127.0.0.1:3001:3001` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `DISABLE_TELEMETRY` | `true` | Default: `true`. |
| `PASSWORDLOWERCASE` | `1` | Default: `1`. |
| `PASSWORDMAXCHAR` | `250` | Default: `250`. |
| `PASSWORDMINCHAR` | `6` | Default: `6`. |
| `PASSWORDNUMERIC` | `1` | Default: `1`. |
| `PASSWORDREQUIREMENTS` | `1` | Default: `1`. |
| `PASSWORDSYMBOL` | `1` | Default: `1`. |
| `PASSWORDUPPERCASE` | `1` | Default: `1`. |
| `SERVICE_PASSWORD_SIGKEY` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_SIGSALT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_JWTSECRET` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_AUTHTOKEN` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVER_PORT` | `3001` | Default: `3001`. |
| `UID` | `1000` | Default: `1000`. |
| `GID` | `1000` | Default: `1000`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
