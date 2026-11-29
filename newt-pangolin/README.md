# Newt Pangolin

Pangolin tunnels your services to the internet so you can access anything from anywhere.

- **Documentation**: https://docs.digpangolin.com/manage/sites/install-site
- **Category**: `proxy`
- **Tags**: wireguard, reverse-proxy, zero-trust-network-access, open source

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh newt-pangolin
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 newt-pangolin
   ```

2. **Start the service:**
   ```bash
   cd newt-pangolin
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `newt` | `fosrl/newt:1.20.0` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `PANGOLIN_ENDPOINT` | `https://pangolin.domain.tld` | Default: `https://pangolin.domain.tld`. |
| `NEWT_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `NEWT_SECRET` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
