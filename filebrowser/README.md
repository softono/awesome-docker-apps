# Filebrowser

FileBrowser is a web-based file manager and file explorer with a user-friendly interface.

- **Documentation**: https://filebrowser.org
- **Category**: `storage`
- **Tags**: file-management, storage-access, data-organization, file-utilization, administration-tool

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh filebrowser
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 filebrowser
   ```

2. **Start the service:**
   ```bash
   cd filebrowser
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `filebrowser` | `filebrowser/filebrowser:v2.63.23` | `127.0.0.1:80:80` |

## Included Files

- `database.db`
- `filebrowser.json`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
