# Matrix Synapse With Sqlite

Chat securely with your family, friends, community, or build great apps with Matrix!

- **Documentation**: https://element-hq.github.io/synapse/latest/welcome_and_overview.html
- **Category**: `messaging`
- **Tags**: chat,slack,discord,voip,video,call,matrix,synapse,sqlite

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir matrix-synapse-with-sqlite && cd matrix-synapse-with-sqlite
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/matrix-synapse-with-sqlite/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/matrix-synapse-with-sqlite/.env.example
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
   ./scripts/setup.sh matrix-synapse-with-sqlite
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 matrix-synapse-with-sqlite
   ```

2. **Start the service:**
   ```bash
   cd matrix-synapse-with-sqlite
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `synapse` | `matrixdotorg/synapse:v1.165.0` | `127.0.0.1:8008:8008` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SYNAPSE_SERVER_NAME` | ``(empty)`` | Required configuration value (set before starting). |
| `SYNAPSE_REPORT_STATS` | `no` | Default: `no`. |
| `ENABLE_REGISTRATION` | `false` | Default: `false`. |
| `SERVICE_USER_ADMIN` | `admin` | Default username. |
| `SERVICE_PASSWORD_ADMIN` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_URL_SYNAPSE` | `http://127.0.0.1:8008` | Public/local URL for the service. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
