# Heyform

Allows anyone to create engaging conversational forms for surveys, questionnaires, quizzes, and polls. No coding skills required.

- **Documentation**: https://docs.heyform.net/open-source/self-hosting
- **Category**: `productivity`
- **Tags**: form, builder, forms, survey, quiz, open source, self-hosted, docker

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh heyform
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 heyform
   ```

2. **Start the service:**
   ```bash
   cd heyform
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `heyform` | `heyform/community-edition:v3.0.6` | `127.0.0.1:9157:9157` |
| `mongo` | `percona/percona-server-mongodb:8.3.13` | `-` |
| `keydb` | `eqalpha/keydb:latest` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_HEYFORM` | `http://127.0.0.1:9157` | Public/local URL for the service. |
| `SERVICE_BASE64_64_SESSION` | `generate_random_key:base64\|64` | Auto-generated 64-byte base64 secret. |
| `SERVICE_BASE64_64_FORM` | `generate_random_key:base64\|64` | Auto-generated 64-byte base64 secret. |
| `SERVICE_PASSWORD_KEYDB` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
