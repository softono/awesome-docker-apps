# Vault

HashiCorp Vault securely stores and controls access to secrets.

- **Documentation**: https://developer.hashicorp.com/vault/docs/deploy/run-container
- **Category**: `security`
- **Tags**: vault,hashicorp,secrets,security,encryption

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir vault && cd vault
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/vault/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/vault/.env.example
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
