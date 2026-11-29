# Memos

An open-source, lightweight note-taking solution. The pain-less way to create your meaningful notes. Your Notes, Your Way.

- **Documentation**: https://github.com/usememos/memos
- **Category**: `productivity`
- **Tags**: note-taking,microblog,social-network,markdown

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh memos
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 memos
   ```

2. **Start the service:**
   ```bash
   cd memos
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `memos` | `neosmemo/memos:26.11.0` | `127.0.0.1:5230:5230` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
