# Mediawiki

MediaWiki is a collaboration and documentation platform brought to you by a vibrant community.

- **Documentation**: https://www.mediawiki.org
- **Category**: `cms`
- **Tags**: wiki, collaboration, documentation

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh mediawiki
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 mediawiki
   ```

2. **Start the service:**
   ```bash
   cd mediawiki
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `mediawiki` | `mediawiki:1.46.2` | `127.0.0.1:80:80` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
