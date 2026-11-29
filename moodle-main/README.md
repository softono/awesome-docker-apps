# Moodle

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `mariadb` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Moodle is the world’s most customisable and trusted eLearning solution that empowers educators to improve our world.

- **Documentation**: https://moodle.org
- **Category**: `cms`
- **Tags**: moodle, elearning, education, lms, cms, open, source, low, code

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh moodle
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 moodle
   ```

2. **Start the service:**
   ```bash
   cd moodle
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `mariadb` | `mariadb:11.1` | `127.0.0.1:8080:8080` |
| `moodle` | `docker.io/bitnamilegacy/moodle:5.0.2` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `MOODLE_USERNAME` | `user` | Default: `user`. |
| `MOODLE_SITE_NAME` | `New Site` | Default: `New Site`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
