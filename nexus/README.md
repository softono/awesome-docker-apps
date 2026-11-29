# Nexus

Open source Universal Repository Manager (x86_64 version, official), default credentials: admin/admin123

- **Documentation**: https://help.sonatype.com/en/sonatype-nexus-repository.html
- **Category**: `devtools`
- **Tags**: repository, manager, open source, docker, docker, registry, container

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh nexus
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 nexus
   ```

2. **Start the service:**
   ```bash
   cd nexus
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `nexus` | `sonatype/nexus3:3.98.1` | `127.0.0.1:8081:8081` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `NEXUS_SECURITY_RANDOMPASSWORD` | `false` | Default: `false`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
