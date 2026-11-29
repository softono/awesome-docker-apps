# Rustfs

RustFS is a high-performance distributed storage system built with Rust, compatible with Amazon S3 APIs.

- **Documentation**: https://docs.rustfs.com/installation/docker/
- **Category**: `storage`
- **Tags**: object, storage, server, s3, api, rust

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh rustfs
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 rustfs
   ```

2. **Start the service:**
   ```bash
   cd rustfs
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `rustfs` | `rustfs/rustfs:1.0.6` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `RUSTFS_ADDRESS` | `0.0.0.0:9000` | Default: `0.0.0.0:9000`. |
| `RUSTFS_CONSOLE_ADDRESS` | `0.0.0.0:9001` | Default: `0.0.0.0:9001`. |
| `RUSTFS_CORS_ALLOWED_ORIGINS` | `*` | Default: `*`. |
| `RUSTFS_CONSOLE_CORS_ALLOWED_ORIGINS` | `*` | Default: `*`. |
| `RUSTFS_CONSOLE_ENABLE` | `true` | Default: `true`. |
| `RUSTFS_SERVER_DOMAINS` | ``(empty)`` | Required configuration value (set before starting). |
| `RUSTFS_EXTERNAL_ADDRESS` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
