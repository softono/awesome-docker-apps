# Easyappointments

Schedule Anything. Let's start with easy! Get the best free online appointment scheduler on your server, today.

- **Documentation**: https://easyappointments.org/
- **Category**: `productivity`
- **Tags**: calendar, scheduling, database

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh easyappointments
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 easyappointments
   ```

2. **Start the service:**
   ```bash
   cd easyappointments
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `easyappointments` | `alextselegidis/easyappointments:1.6.1` | `127.0.0.1:80:80` |
| `mysql` | `mysql:8` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_EASYAPPOINTMENTS` | `http://127.0.0.1:80` | Public/local URL for the service. |
| `SERVICE_PASSWORD_EASYAPPOINTMENTS` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
