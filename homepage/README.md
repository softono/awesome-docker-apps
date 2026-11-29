# Homepage

A modern, fully static, fast, secure fully proxied, highly customizable application dashboard

- **Documentation**: https://gethomepage.dev/latest/
- **Category**: `productivity`
- **Tags**: dashboard, homepage

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh homepage
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 homepage
   ```

2. **Start the service:**
   ```bash
   cd homepage
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `homepage` | `ghcr.io/gethomepage/homepage:v2.8.0` | `127.0.0.1:3000:3000` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_HOMEPAGE` | `http://127.0.0.1:3000` | Public/local URL for the service. |
| `SERVICE_FQDN_HOMEPAGE` | `localhost` | Domain/hostname for the service. |

## Included Files

- `config/bookmarks.yaml`
- `config/custom.css`
- `config/custom.js`
- `config/docker.yaml`
- `config/kubernetes.yaml`
- `config/services.yaml`
- `config/settings.yaml`
- `config/widgets.yaml`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
