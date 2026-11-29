# Bitcoin Core

A self-hosted Bitcoin Core full node.

- **Documentation**: https://hub.docker.com/r/ruimarinho/bitcoin-core/
- **Category**: `backend`
- **Tags**: cryptocurrency, node, blockchain, bitcoin

## Getting Started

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
