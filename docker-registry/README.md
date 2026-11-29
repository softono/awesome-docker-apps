# Docker Registry

The Docker Registry lets you distribute Docker images.

- **Documentation**: https://distribution.github.io/distribution/
- **Category**: `devtools`
- **Tags**: registry,images,docker

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh docker-registry
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 docker-registry
   ```

2. **Start the service:**
   ```bash
   cd docker-registry
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `registry` | `registry:3` | `127.0.0.1:5000:5000` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_REGISTRY` | `admin` | Default username. |
| `SERVICE_PASSWORD_REGISTRY` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Included Files

- `etc/entrypoint.sh`
- `config/config.yml`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
