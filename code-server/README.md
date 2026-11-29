# Code Server

Code-Server is a web-based code editor that enables remote coding and collaboration from any device, anywhere.

- **Documentation**: https://coder.com/docs/code-server/latest
- **Category**: `devtools`
- **Tags**: code, editor, remote, collaboration

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh code-server
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 code-server
   ```

2. **Start the service:**
   ```bash
   cd code-server
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `code-server` | `lscr.io/linuxserver/code-server:4.145.2` | `127.0.0.1:8443:8443` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
