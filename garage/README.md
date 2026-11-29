# Garage

Garage is an S3-compatible distributed object storage service designed for self-hosting.

- **Documentation**: https://garagehq.deuxfleurs.fr/documentation/
- **Category**: `storage`
- **Tags**: object, storage, server, s3, api, distributed

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh garage
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 garage
   ```

2. **Start the service:**
   ```bash
   cd garage
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `garage` | `dxflrs/garage:v2.5.0` | `127.0.0.1:3900:3900` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_HEX_64_RPCSECRET` | `generate_random_key:hex\|64` | Auto-generated 64-character hex key. |
| `SERVICE_USER_GARAGE` | `admin` | Default username. |
| `SERVICE_PASSWORD_64_GARAGE` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `GARAGE_DEFAULT_BUCKET` | `default` | Default: `default`. |
| `RUST_LOG` | `garage=info` | Default: `garage=info`. |

## Included Files

- `garage.toml`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
