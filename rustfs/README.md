# Rustfs

RustFS is a high-performance distributed storage system built with Rust, compatible with Amazon S3 APIs.

- **Documentation**: https://docs.rustfs.com/installation/docker/
- **Category**: `storage`
- **Tags**: object, storage, server, s3, api, rust

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir rustfs && cd rustfs
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/rustfs/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/rustfs/.env.example
   ```

2. **Configure `.env`:**
   ```bash
   cp .env.example .env
   ```
   Open `.env` and customize domains, ports, or credentials. If the file contains any `generate_random_key:<type>|<length>` placeholders, replace them with your own secure random values (for example using `openssl rand -hex 16`).

3. **Start the service:**
   ```bash
   docker compose up -d
   ```

### Method 2: Clone the Full Repository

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
