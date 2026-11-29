# Silverbullet

SilverBullet is a tool to develop, organize, and structure your personal knowledge and to make it universally accessible across all your devices.

- **Documentation**: https://v2.silverbullet.md/Install/Configuration
- **Category**: `productivity`
- **Tags**: note-taking,markdown,pkm

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh silverbullet
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 silverbullet
   ```

2. **Start the service:**
   ```bash
   cd silverbullet
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `silverbullet` | `ghcr.io/silverbulletmd/silverbullet:v2` | `127.0.0.1:3000:3000` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_SILVERBULLET` | `admin` | Default username. |
| `SERVICE_PASSWORD_SILVERBULLET` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
