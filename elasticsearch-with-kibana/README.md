# Elasticsearch With Kibana

Elastic + Kibana is a Free and Open Source Search, Monitoring, and Visualization Stack

- **Documentation**: https://www.elastic.co/docs/deploy-manage/deploy/self-managed/install-kibana-with-docker
- **Category**: `monitoring`
- **Tags**: elastic,kibana,elasticsearch,search,visualization,logging,monitoring,observability,analytics,stack,devops

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh elasticsearch-with-kibana
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 elasticsearch-with-kibana
   ```

2. **Start the service:**
   ```bash
   cd elasticsearch-with-kibana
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
