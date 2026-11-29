# Bitcoin Core

A self-hosted Bitcoin Core full node.

- **Documentation**: https://hub.docker.com/r/ruimarinho/bitcoin-core/
- **Category**: `backend`
- **Tags**: cryptocurrency, node, blockchain, bitcoin

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir bitcoin-core && cd bitcoin-core
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/bitcoin-core/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/bitcoin-core/.env.example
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
   ./scripts/setup.sh bitcoin-core
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 bitcoin-core
   ```

2. **Start the service:**
   ```bash
   cd bitcoin-core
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
