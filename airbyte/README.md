# Airbyte

Open-source data movement for ELT pipelines and AI agents.

- **Documentation**: https://docs.airbyte.com
- **Category**: `analytics`
- **Tags**: analytics, data, elt, pipeline

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir airbyte && cd airbyte
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/airbyte/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/airbyte/.env.example
   ```

2. **Configure `.env`:**

   **Option A: Automated (Recommended)** — Download and run the setup script to create `.env` and automatically generate secure random values for any `generate_random_key:<type>|<length>` placeholders (`alnum`, `hex`, or `base64`):

   **Linux / macOS / Git Bash:**
   ```bash
   curl -fsSL -o setup.sh https://raw.githubusercontent.com/softono/awesome-docker-apps/main/scripts/setup.sh
   chmod +x setup.sh
   ./setup.sh
   ```

   **Windows (PowerShell):**
   ```powershell
   curl.exe -fsSL -o setup.ps1 https://raw.githubusercontent.com/softono/awesome-docker-apps/main/scripts/setup.ps1
   .\setup.ps1
   ```

   **Option B: Manual** — Copy `.env.example` to `.env` and replace any `generate_random_key:<type>|<length>` placeholders manually (for example using `openssl rand -hex 16`):
   ```bash
   cp .env.example .env
   ```

   Open `.env` and customize any domains, ports, or credentials as needed.

3. **Start the service:**
   ```bash
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `db` | `airbyte/db:2.2.0` | `127.0.0.1:8001:8001` |
| `rustfs` | `rustfs/rustfs:1.0.1` | `-` |
| `rustfs-init` | `rustfs/rc:v0.1.36` | `-` |
| `temporal` | `temporalio/auto-setup:1.27.2` | `-` |
| `k3s` | `rancher/k3s:v1.36.3-k3s1` | `-` |
| `docker-dns` | `rancher/mirrored-coredns-coredns:1.14.7` | `-` |
| `k3s-bootstrap` | `rancher/k3s:v1.36.3-k3s1` | `-` |
| `dataplane-credentials` | `rancher/k3s:v1.36.3-k3s1` | `-` |
| `bootloader` | `airbyte/bootloader:2.2.0` | `-` |
| `server` | `airbyte/server:2.2.0` | `-` |
| `manifest-server` | `airbyte/manifest-server:7.23.7` | `-` |
| `workload-api-server` | `airbyte/workload-api-server:2.2.0` | `-` |
| `worker` | `airbyte/worker:2.2.0` | `-` |
| `cron` | `airbyte/cron:2.2.0` | `-` |
| `workload-launcher` | `airbyte/workload-launcher:2.2.0` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `DATABASE_DB` | `db-airbyte` | Default: `db-airbyte`. |
| `DATABASE_USER` | `airbyte` | Default: `airbyte`. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `MINIO_ROOT_USER` | `minio` | Default: `minio`. |
| `SERVICE_PASSWORD_MINIO` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_AIRBYTEADMIN` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_AIRBYTECLIENTID` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_AIRBYTECLIENTSECRET` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_64_AIRBYTEJWTSECRET` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `SERVICE_URL_AIRBYTE_8001` | `http://127.0.0.1:8001` | Public/local URL for the service. |
| `AIRBYTE_ENABLE_UNSAFE_CODE` | `false` | Default: `false`. |

## Included Files

- `scripts/init-rustfs.sh`
- `config/temporal-dynamicconfig.yaml`
- `config/docker-dns.Corefile`
- `config/k3s-resources.yaml`
- `scripts/bootstrap-k3s.sh`
- `scripts/export-dataplane-credentials.sh`
- `scripts/start-workload-launcher.sh`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
