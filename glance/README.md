# Glance

A self-hosted dashboard that puts all your feeds in one place.

- **Documentation**: https://github.com/glanceapp/glance
- **Category**: `productivity`
- **Tags**: dashboard, server, applications, interface, rrss

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh glance
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 glance
   ```

2. **Start the service:**
   ```bash
   cd glance
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `glance` | `glanceapp/glance:v0.8.8` | `127.0.0.1:8080:8080` |

## Included Files

- `config/glance.yml`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
