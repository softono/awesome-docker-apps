# Netbird Proxy

NetBird reverse proxy. Expose services of your NetBird network to the internet, with automatic TLS certificates.

- **Documentation**: https://docs.netbird.io/selfhosted/migration/enable-reverse-proxy
- **Category**: `vpn`
- **Tags**: wireguard, reverse-proxy, vpn, zero-trust-network-access, open source

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh netbird-proxy
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 netbird-proxy
   ```

2. **Start the service:**
   ```bash
   cd netbird-proxy
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `netbird-proxy` | `netbirdio/reverse-proxy:0.83.1` | `80:80, 443:443` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `NB_PROXY_TOKEN` | ``(empty)`` | Required configuration value (set before starting). |
| `NB_PROXY_MANAGEMENT_ADDRESS` | `https://api.netbird.io:443` | Default: `https://api.netbird.io:443`. |
| `NB_PROXY_DOMAIN` | ``(empty)`` | Required configuration value (set before starting). |
| `NB_PROXY_PRIVATE` | `true` | Default: `true`. |
| `NB_PROXY_ACME_CERTIFICATES` | `true` | Default: `true`. |
| `NB_PROXY_ALLOW_INSECURE` | `false` | Default: `false`. |
| `NB_PROXY_LOG_LEVEL` | `info` | Default: `info`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
