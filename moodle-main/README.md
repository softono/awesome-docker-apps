# Moodle

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `mariadb` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Moodle is the world’s most customisable and trusted eLearning solution that empowers educators to improve our world.

- **Documentation**: https://moodle.org
- **Category**: `cms`
- **Tags**: moodle, elearning, education, lms, cms, open, source, low, code

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir moodle-main && cd moodle-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/moodle-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/moodle-main/.env.example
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
