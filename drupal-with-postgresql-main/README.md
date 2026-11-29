# Drupal With Postgresql

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Drupal is a free and open-source web content management system written in PHP and distributed under the GNU General Public License.

- **Documentation**: https://www.drupal.org/about
- **Category**: `cms`
- **Tags**: cms, blog, content, management, postgresql

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh drupal-with-postgresql
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 drupal-with-postgresql
   ```

2. **Start the service:**
   ```bash
   cd drupal-with-postgresql
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `drupal` | `drupal:11-apache` | `127.0.0.1:80:80` |
| `postgres` | `postgres:16` | `-` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
