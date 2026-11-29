# Netbird Client

Connect your devices into a secure WireGuard®-based overlay network with SSO, MFA and granular access controls.

- **Documentation**: https://docs.netbird.io/how-to/examples#net-bird-client-in-docker
- **Category**: `vpn`
- **Tags**: wireguard, mesh-networks, vpn, zero-trust-network-access, open source

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh netbird-client
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 netbird-client
   ```

2. **Start the service:**
   ```bash
   cd netbird-client
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `netbird-client` | `netbirdio/netbird:0.83.1` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `NB_SETUP_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `NB_MANAGEMENT_URL` | `https://api.netbird.io:443` | Default: `https://api.netbird.io:443`. |
| `NB_ENABLE_ROSENPASS` | `false` | Default: `false`. |
| `NB_LAZY_CONN` | `off` | Default: `off`. |
| `NB_LOG_LEVEL` | `info` | Default: `info`. |
| `NB_DISABLE_DNS` | `false` | Default: `false`. |
| `NB_ALLOW_SERVER_SSH` | `false` | Default: `false`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
