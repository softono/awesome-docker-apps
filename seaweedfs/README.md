# Seaweedfs

SeaweedFS is a simple and highly scalable distributed file system. Compatible with S3, with an admin web interface.

- **Documentation**: https://github.com/seaweedfs/seaweedfs
- **Category**: `storage`
- **Tags**: object, storage, server, s3, api

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh seaweedfs
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 seaweedfs
   ```

2. **Start the service:**
   ```bash
   cd seaweedfs
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `seaweedfs-master` | `chrislusf/seaweedfs:4.53` | `127.0.0.1:8333:8333` |
| `seaweedfs-admin` | `chrislusf/seaweedfs:4.53` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_S3` | `admin` | Default username. |
| `SERVICE_PASSWORD_S3` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_USER_ADMIN` | `admin` | Default username. |
| `SERVICE_PASSWORD_ADMIN` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SEAWEED_USER_ADMIN` | ``(empty)`` | Required configuration value (set before starting). |
| `SEAWEED_PASSWORD_ADMIN` | ``(empty)`` | Required configuration value (set before starting). |

## Included Files

- `base-config.json`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
