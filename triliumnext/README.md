# Triliumnext

Build your personal knowledge base with TriliumNext Notes.

- **Documentation**: https://github.com/TriliumNext/Trilium
- **Category**: `productivity`
- **Tags**: self-hosted, notes, todo, organize, markdown, wiki

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh triliumnext
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 triliumnext
   ```

2. **Start the service:**
   ```bash
   cd triliumnext
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `triliumnext` | `ghcr.io/triliumnext/trilium:v0.107.0` | `127.0.0.1:8080:8080` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TZ` | `Europe/Berlin` | Default: `Europe/Berlin`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
