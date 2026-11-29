# Evolution Api

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `redis`, `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Multi-platform messaging (whatsapp and more) integration API

- **Documentation**: https://doc.evolution-api.com/v2/en/get-started/introduction
- **Category**: `backend`
- **Tags**: evolution-api,evo-api,evolution,whatsapp,api,postgres,redis

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir evolution-api-main && cd evolution-api-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/evolution-api-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/evolution-api-main/.env.example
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
| `api` | `evoapicloud/evolution-api:v2.3.7` | `127.0.0.1:8080:8080` |
| `redis` | `redis:8-alpine` | `-` |
| `postgres` | `postgres:16-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_EVO` | `http://127.0.0.1:8080` | Public/local URL for the service. |
| `DB_TYPE` | `postgresdb` | Default: `postgresdb`. |
| `POSTGRES_DB` | `postgres` | Default: `postgres`. |
| `DB_POSTGRESDB_HOST` | `postgres` | Default: `postgres`. |
| `DB_POSTGRESDB_PORT` | `5432` | Default: `5432`. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `DATABASE_PROVIDER` | `postgresql` | Default: `postgresql`. |
| `DEL_INSTANCE` | `false` | Default: `false`. |
| `DATABASE_SAVE_DATA_INSTANCE` | `true` | Default: `true`. |
| `DATABASE_SAVE_DATA_NEW_MESSAGE` | `true` | Default: `true`. |
| `DATABASE_SAVE_MESSAGE_UPDATE` | `true` | Default: `true`. |
| `DATABASE_SAVE_DATA_CONTACTS` | `true` | Default: `true`. |
| `DATABASE_SAVE_DATA_CHATS` | `true` | Default: `true`. |
| `DATABASE_SAVE_DATA_LABELS` | `true` | Default: `true`. |
| `DATABASE_SAVE_DATA_HISTORIC` | `true` | Default: `true`. |
| `DATABASE_CONNECTION_CLIENT_NAME` | `evolution_v2` | Default: `evolution_v2`. |
| `RABBITMQ_ENABLED` | `false` | Default: `false`. |
| `RABBITMQ_URI` | `amqp://admin:admin@rabbitmq:5672/default` | Default: `amqp://admin:admin@rabbitmq:5672/default`. |
| `RABBITMQ_EXCHANGE_NAME` | `evolution_v2` | Default: `evolution_v2`. |
| `RABBITMQ_GLOBAL_ENABLED` | `false` | Default: `false`. |
| `RABBITMQ_EVENTS_APPLICATION_STARTUP` | `false` | Default: `false`. |
| `RABBITMQ_EVENTS_INSTANCE_CREATE` | `false` | Default: `false`. |
| `RABBITMQ_EVENTS_INSTANCE_DELETE` | `false` | Default: `false`. |
| `RABBITMQ_EVENTS_QRCODE_UPDATED` | `false` | Default: `false`. |
| `RABBITMQ_EVENTS_MESSAGES_SET` | `false` | Default: `false`. |
| `RABBITMQ_EVENTS_MESSAGES_UPSERT` | `true` | Default: `true`. |
| `RABBITMQ_EVENTS_MESSAGES_EDITED` | `false` | Default: `false`. |
| `RABBITMQ_EVENTS_MESSAGES_UPDATE` | `false` | Default: `false`. |
| `RABBITMQ_EVENTS_MESSAGES_DELETE` | `false` | Default: `false`. |
| `RABBITMQ_EVENTS_SEND_MESSAGE` | `false` | Default: `false`. |
| `RABBITMQ_EVENTS_CONTACTS_SET` | `false` | Default: `false`. |
| `RABBITMQ_EVENTS_CONTACTS_UPSERT` | `false` | Default: `false`. |
| `RABBITMQ_EVENTS_CONTACTS_UPDATE` | `false` | Default: `false`. |
| `RABBITMQ_EVENTS_PRESENCE_UPDATE` | `false` | Default: `false`. |
| `RABBITMQ_EVENTS_CHATS_SET` | `false` | Default: `false`. |
| `RABBITMQ_EVENTS_CHATS_UPSERT` | `false` | Default: `false`. |
| `RABBITMQ_EVENTS_CHATS_UPDATE` | `false` | Default: `false`. |
| `RABBITMQ_EVENTS_CHATS_DELETE` | `false` | Default: `false`. |
| `RABBITMQ_EVENTS_GROUPS_UPSERT` | `false` | Default: `false`. |
| `RABBITMQ_EVENTS_GROUP_UPDATE` | `false` | Default: `false`. |
| `RABBITMQ_EVENTS_GROUP_PARTICIPANTS_UPDATE` | `false` | Default: `false`. |
| `RABBITMQ_EVENTS_CONNECTION_UPDATE` | `true` | Default: `true`. |
| `RABBITMQ_EVENTS_CALL` | `false` | Default: `false`. |
| `RABBITMQ_EVENTS_TYPEBOT_START` | `false` | Default: `false`. |
| `RABBITMQ_EVENTS_TYPEBOT_CHANGE_STATUS` | `false` | Default: `false`. |
| `SQS_ENABLED` | `false` | Default: `false`. |
| `SQS_ACCESS_KEY_ID` | ``(empty)`` | Optional configuration value. |
| `SQS_SECRET_ACCESS_KEY` | ``(empty)`` | Optional configuration value. |
| `SQS_ACCOUNT_ID` | ``(empty)`` | Optional configuration value. |
| `SQS_REGION` | ``(empty)`` | Optional configuration value. |
| `WEBSOCKET_ENABLED` | `false` | Default: `false`. |
| `WEBSOCKET_GLOBAL_EVENTS` | `false` | Default: `false`. |
| `WA_BUSINESS_TOKEN_WEBHOOK` | `evolution` | Default: `evolution`. |
| `WA_BUSINESS_URL` | `https://graph.facebook.com` | Default: `https://graph.facebook.com`. |
| `WA_BUSINESS_VERSION` | `v20.0` | Default: `v20.0`. |
| `WA_BUSINESS_LANGUAGE` | `pt_BR` | Default: `pt_BR`. |
| `WEBHOOK_GLOBAL_URL` | `''` | Default: `''`. |
| `WEBHOOK_GLOBAL_ENABLED` | `false` | Default: `false`. |
| `WEBHOOK_GLOBAL_WEBHOOK_BY_EVENTS` | `false` | Default: `false`. |
| `WEBHOOK_EVENTS_APPLICATION_STARTUP` | `false` | Default: `false`. |
| `WEBHOOK_EVENTS_QRCODE_UPDATED` | `true` | Default: `true`. |
| `WEBHOOK_EVENTS_MESSAGES_SET` | `true` | Default: `true`. |
| `WEBHOOK_EVENTS_MESSAGES_UPSERT` | `true` | Default: `true`. |
| `WEBHOOK_EVENTS_MESSAGES_EDITED` | `true` | Default: `true`. |
| `WEBHOOK_EVENTS_MESSAGES_UPDATE` | `true` | Default: `true`. |
| `WEBHOOK_EVENTS_MESSAGES_DELETE` | `true` | Default: `true`. |
| `WEBHOOK_EVENTS_SEND_MESSAGE` | `true` | Default: `true`. |
| `WEBHOOK_EVENTS_CONTACTS_SET` | `true` | Default: `true`. |
| `WEBHOOK_EVENTS_CONTACTS_UPSERT` | `true` | Default: `true`. |
| `WEBHOOK_EVENTS_CONTACTS_UPDATE` | `true` | Default: `true`. |
| `WEBHOOK_EVENTS_PRESENCE_UPDATE` | `true` | Default: `true`. |
| `WEBHOOK_EVENTS_CHATS_SET` | `true` | Default: `true`. |
| `WEBHOOK_EVENTS_CHATS_UPSERT` | `true` | Default: `true`. |
| `WEBHOOK_EVENTS_CHATS_UPDATE` | `true` | Default: `true`. |
| `WEBHOOK_EVENTS_CHATS_DELETE` | `true` | Default: `true`. |
| `WEBHOOK_EVENTS_GROUPS_UPSERT` | `true` | Default: `true`. |
| `WEBHOOK_EVENTS_GROUPS_UPDATE` | `true` | Default: `true`. |
| `WEBHOOK_EVENTS_GROUP_PARTICIPANTS_UPDATE` | `true` | Default: `true`. |
| `WEBHOOK_EVENTS_CONNECTION_UPDATE` | `true` | Default: `true`. |
| `WEBHOOK_EVENTS_LABELS_EDIT` | `true` | Default: `true`. |
| `WEBHOOK_EVENTS_LABELS_ASSOCIATION` | `true` | Default: `true`. |
| `WEBHOOK_EVENTS_CALL` | `true` | Default: `true`. |
| `WEBHOOK_EVENTS_TYPEBOT_START` | `false` | Default: `false`. |
| `WEBHOOK_EVENTS_TYPEBOT_CHANGE_STATUS` | `false` | Default: `false`. |
| `WEBHOOK_EVENTS_ERRORS` | `false` | Default: `false`. |
| `WEBHOOK_EVENTS_ERRORS_WEBHOOK` | ``(empty)`` | Optional configuration value. |
| `CONFIG_SESSION_PHONE_CLIENT` | `Evolution API V2` | Default: `Evolution API V2`. |
| `CONFIG_SESSION_PHONE_NAME` | `Chrome` | Default: `Chrome`. |
| `QRCODE_LIMIT` | `30` | Default: `30`. |
| `OPENAI_ENABLED` | `true` | Default: `true`. |
| `DIFY_ENABLED` | `true` | Default: `true`. |
| `FLOWISE_ENABLED` | `true` | Default: `true`. |
| `N8N_ENABLED` | `true` | Default: `true`. |
| `TYPEBOT_ENABLED` | `true` | Default: `true`. |
| `TYPEBOT_API_VERSION` | `latest` | Default: `latest`. |
| `CHATWOOT_ENABLED` | `true` | Default: `true`. |
| `CHATWOOT_MESSAGE_READ` | `true` | Default: `true`. |
| `CHATWOOT_MESSAGE_DELETE` | `true` | Default: `true`. |
| `CHATWOOT_IMPORT_PLACEHOLDER_MEDIA_MESSAGE` | `true` | Default: `true`. |
| `CACHE_REDIS_ENABLED` | `true` | Default: `true`. |
| `CACHE_REDIS_URI` | `redis://redis:6379/6` | Default: `redis://redis:6379/6`. |
| `CACHE_REDIS_PREFIX_KEY` | `evolution_v2` | Default: `evolution_v2`. |
| `CACHE_REDIS_SAVE_INSTANCES` | `false` | Default: `false`. |
| `CACHE_LOCAL_ENABLED` | `false` | Default: `false`. |
| `S3_ENABLED` | `false` | Default: `false`. |
| `S3_ACCESS_KEY` | ``(empty)`` | Optional configuration value. |
| `S3_SECRET_KEY` | ``(empty)`` | Optional configuration value. |
| `S3_BUCKET` | `evolution` | Default: `evolution`. |
| `S3_PORT` | `443` | Default: `443`. |
| `S3_REGION` | `us-east-1` | Default: `us-east-1`. |
| `S3_ENDPOINT` | `files.site.com` | Default: `files.site.com`. |
| `S3_USE_SSL` | `true` | Default: `true`. |
| `SERVICE_PASSWORD_AUTHENTICATIONAPIKEY` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `AUTHENTICATION_EXPOSE_IN_FETCH_INSTANCES` | `true` | Default: `true`. |
| `LANGUAGE` | `en` | Default: `en`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
