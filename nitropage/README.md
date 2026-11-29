# Nitropage

Nitropage is an extensible, visual website builder, offering a growing library of versatile building blocks, focal-point image cropping and sovereign font management.

- **Documentation**: https://nitropage.org
- **Category**: `cms`
- **Tags**: nitropage, builder, editor, wysiwyg, cms, content, management

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh nitropage
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 nitropage
   ```

2. **Start the service:**
   ```bash
   cd nitropage
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `nitropage` | `nitropage/nitropage:0.70.3-sqlite` | `127.0.0.1:3000:3000` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_BASE64_SALT` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |
| `SERVICE_PASSWORD_64_SESSION` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
