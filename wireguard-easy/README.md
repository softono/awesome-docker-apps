# Wireguard Easy

The easiest way to run WireGuard VPN + Web-based Admin UI.

- **Documentation**: https://wg-easy.github.io/wg-easy/latest/
- **Category**: `vpn`
- **Tags**: wireguard,vpn,web,admin

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh wireguard-easy
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 wireguard-easy
   ```

2. **Start the service:**
   ```bash
   cd wireguard-easy
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `wg-easy` | `ghcr.io/wg-easy/wg-easy:15.5.0` | `51820:51820/udp` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_ADMIN` | `admin` | Default username. |
| `SERVICE_PASSWORD_ADMIN` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_FQDN_WIREGUARDEASY` | `localhost` | Domain/hostname for the service. |
| `INSECURE` | `false` | Default: `false`. |
| `DISABLE_IPV6` | `true` | Default: `true`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
