# Vault

HashiCorp Vault securely stores and controls access to secrets.

- **Documentation**: https://developer.hashicorp.com/vault/docs/deploy/run-container
- **Category**: `security`
- **Tags**: vault,hashicorp,secrets,security,encryption

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh vault
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 vault
   ```

2. **Start the service:**
   ```bash
   cd vault
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `vault` | `hashicorp/vault:${VAULT_VERSION:-2.2.2}` | `127.0.0.1:8200:8200` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `VAULT_VERSION` | `2.2.2` | Default: `2.2.2`. |
| `SERVICE_URL_VAULT_8200` | `http://127.0.0.1:8200` | Public/local URL for the service. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
