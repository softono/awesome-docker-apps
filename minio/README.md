# Minio

MinIO is a high performance object storage server compatible with Amazon S3 APIs.

- **Documentation**: https://min.io/docs/minio/container/index.html
- **Category**: `storage`
- **Tags**: object, storage, server, s3, api

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh minio
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 minio
   ```

2. **Start the service:**
   ```bash
   cd minio
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `minio` | `pgsty/silo:RELEASE.2026-10-15T00-00-00Z` | `-` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
