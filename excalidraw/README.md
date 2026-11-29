# Excalidraw

Virtual whiteboard for sketching hand-drawn like diagrams

- **Documentation**: https://docs.excalidraw.com/docs
- **Category**: `productivity`
- **Tags**: canvas,diagrams,drawing,productivity,whiteboard

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh excalidraw
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 excalidraw
   ```

2. **Start the service:**
   ```bash
   cd excalidraw
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `excalidraw` | `excalidraw/excalidraw:latest` | `127.0.0.1:80:80` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
