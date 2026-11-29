# Cyberchef

The Cyber Swiss Army Knife - a web app for encryption, encoding, compression and data analysis

- **Documentation**: https://github.com/gchq/CyberChef
- **Category**: `security`
- **Tags**: encryption, encoding, compression, data analysis, tools, development

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh cyberchef
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 cyberchef
   ```

2. **Start the service:**
   ```bash
   cd cyberchef
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `cyberchef` | `ghcr.io/gchq/cyberchef:11.5.0` | `127.0.0.1:8080:8080` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
