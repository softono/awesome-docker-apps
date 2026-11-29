# Gitlab

The all-in-one DevOps platform for seamless collaboration and continuous delivery.

- **Documentation**: https://docs.gitlab.com/ee/install/docker.html
- **Category**: `git`
- **Tags**: gitlab, devops, continuousintegration, continuousdelivery, versioncontrol, collaboration, ci/cd, sourcecodemanagement, automation, codereview, agiledevelopment, projectmanagement, opensource, repositoryhosting, pipelineautomation, git, softwaredevelopment, issuetracking, teamcollaboration, deploymentautomation, securityintegration

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir gitlab && cd gitlab
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/gitlab/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/gitlab/.env.example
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
| `gitlab` | `gitlab/gitlab-ce:19.5.5-ce.0` | `2222:22` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TZ` | `UTC` | Default: `UTC`. |
| `GITLAB_TIMEZONE` | `UTC` | Default: `UTC`. |
| `GITLAB_SMTP_ENABLE` | `false` | Default: `false`. |
| `GITLAB_SMTP_PORT` | `587` | Default: `587`. |
| `GITLAB_SMTP_USER_NAME` | ``(empty)`` | Required configuration value (set before starting). |
| `GITLAB_SMTP_PASSWORD` | ``(empty)`` | Required configuration value (set before starting). |
| `GITLAB_SMTP_DOMAIN` | ``(empty)`` | Required configuration value (set before starting). |
| `GITLAB_STARTTLS_AUTO` | `true` | Default: `true`. |
| `GITLAB_SMTP_TLS` | `false` | Default: `false`. |
| `GITLAB_EMAIL_FROM` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_URL_GITLAB` | `http://127.0.0.1:80` | Public/local URL for the service. |
| `GITLAB_SMTP_ADDRESS` | ``(empty)`` | Required configuration value (set before starting). |
| `GITLAB_EMAIL_REPLY_TO` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
