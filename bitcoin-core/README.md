# Bitcoin Core

A self-hosted Bitcoin Core full node.

- **Documentation**: https://hub.docker.com/r/ruimarinho/bitcoin-core/
- **Category**: `backend`
- **Tags**: cryptocurrency, node, blockchain, bitcoin

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir bitcoin-core && cd bitcoin-core
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/bitcoin-core/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/bitcoin-core/.env.example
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
| `bitcoin-core` | `ruimarinho/bitcoin-core:32` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `BITCOIN_RPCUSER` | `bitcoinuser` | Default: `bitcoinuser`. |
| `SERVICE_PASSWORD_PASSWORD64` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `BITCOIN_PRINTTOCONSOLE` | `1` | Default: `1`. |
| `BITCOIN_TXINDEX` | `1` | Default: `1`. |
| `BITCOIN_SERVER` | `1` | Default: `1`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
