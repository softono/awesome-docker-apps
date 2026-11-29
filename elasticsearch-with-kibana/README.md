# Elasticsearch With Kibana

Elastic + Kibana is a Free and Open Source Search, Monitoring, and Visualization Stack

- **Documentation**: https://www.elastic.co/docs/deploy-manage/deploy/self-managed/install-kibana-with-docker
- **Category**: `monitoring`
- **Tags**: elastic,kibana,elasticsearch,search,visualization,logging,monitoring,observability,analytics,stack,devops

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir elasticsearch-with-kibana && cd elasticsearch-with-kibana
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/elasticsearch-with-kibana/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/elasticsearch-with-kibana/.env.example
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
| `elasticsearch` | `elastic/elasticsearch:9.5.5` | `127.0.0.1:5601:5601` |
| `kibana` | `kibana:9.5.5` | `-` |
| `kibana-token-generator` | `alpine:3.24.4` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_PASSWORD_ELASTICSEARCH` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_KIBANA` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `ELASTICSEARCH_SERVICEACCOUNTTOKEN` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_FQDN_KIBANA` | `localhost` | Domain/hostname for the service. |
| `SERVICE_URL_KIBANA` | `http://127.0.0.1:5601` | Public/local URL for the service. |
| `SERVICE_PASSWORD_XPACKSECURITY` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_XPACKREPORTING` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_XPACKENCRYPTEDSAVEDOBJECTS` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `TELEMETRY_OPTIN` | `false` | Default: `false`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
