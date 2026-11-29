# Jenkins

Jenkins is an open source automation server, Jenkins provides hundreds of plugins to support building, deploying and automating any project.

- **Documentation**: https://www.jenkins.io/doc/
- **Category**: `ci`
- **Tags**: jenkins, automation, open-source

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh jenkins
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 jenkins
   ```

2. **Start the service:**
   ```bash
   cd jenkins
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `jenkins` | `jenkins/jenkins:2.590` | `127.0.0.1:8080:8080` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
