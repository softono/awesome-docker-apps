# Readeck

Simple web application that lets you save the precious readable content of web pages you like and want to keep forever.

- **Documentation**: https://readeck.org/en/docs/
- **Category**: `productivity`
- **Tags**: read-it-later,pocket-alternative,omnivore-alternative,instapaper-alternative

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh readeck
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 readeck
   ```

2. **Start the service:**
   ```bash
   cd readeck
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `readeck` | `codeberg.org/readeck/readeck:0.23.5` | `127.0.0.1:8000:8000` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `READECK_USE_X_FORWARDED` | `true` | Default: `true`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
