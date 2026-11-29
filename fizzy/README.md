# Fizzy

Kanban tracking tool for issues and ideas by 37signals

- **Documentation**: https://github.com/basecamp/fizzy
- **Category**: `productivity`
- **Tags**: kanban, project management, issues, rails, ruby, basecamp, 37signals

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh fizzy
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 fizzy
   ```

2. **Start the service:**
   ```bash
   cd fizzy
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `fizzy` | `ghcr.io/basecamp/fizzy:main` | `127.0.0.1:80:80` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
