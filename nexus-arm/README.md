# Nexus Arm

Open source Universal Repository Manager (ARM version, community edition), default credentials: admin/admin123

- **Documentation**: https://help.sonatype.com/en/sonatype-nexus-repository.html
- **Category**: `devtools`
- **Tags**: repository, manager, open source, docker, docker, registry, container

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh nexus-arm
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 nexus-arm
   ```

2. **Start the service:**
   ```bash
   cd nexus-arm
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `nexus` | `sonatypecommunity/nexus3:3.77.2` | `127.0.0.1:8081:8081` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
