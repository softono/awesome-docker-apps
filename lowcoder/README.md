# Lowcoder

Lowcoder (forked from OpenBlocks) is a self-hosted, open-source, low-code platform for building internal tools.

- **Documentation**: https://docs.lowcoder.cloud/
- **Category**: `productivity`
- **Tags**: lowcoder,openblocks,low,code,platform,open,source,low,code

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh lowcoder
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 lowcoder
   ```

2. **Start the service:**
   ```bash
   cd lowcoder
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `lowcoder` | `lowcoderorg/lowcoder-ce:3.0.0` | `127.0.0.1:3000:3000` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `LOWCODER_EMAIL_SIGNUP_ENABLED` | `true` | Default: `true`. |
| `SERVICE_PASSWORD_ENCRYPTION` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_SALT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
