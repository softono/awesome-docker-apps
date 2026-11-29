# Redlib

An alternative private front-end to Reddit, with its origins in Libreddit.

- **Documentation**: https://github.com/redlib-org/redlib
- **Category**: `productivity`
- **Tags**: frontend, feed

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh redlib
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 redlib
   ```

2. **Start the service:**
   ```bash
   cd redlib
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `redlib` | `quay.io/redlib/redlib:latest` | `127.0.0.1:8080:8080` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `REDLIB_SFW_ONLY` | `off` | Default: `off`. |
| `REDLIB_BANNER` | `""` | Default: `""`. |
| `REDLIB_ROBOTS_DISABLE_INDEXING` | `off` | Default: `off`. |
| `REDLIB_DEFAULT_FRONT_PAGE` | `worldnews` | Default: `worldnews`. |
| `REDLIB_PUSHSHIFT_FRONTEND` | `undelete.pullpush.io` | Default: `undelete.pullpush.io`. |
| `REDLIB_DEFAULT_LAYOUT` | `card` | Default: `card`. |
| `REDLIB_DEFAULT_WIDE` | `off` | Default: `off`. |
| `REDLIB_DEFAULT_POST_SORT` | `hot` | Default: `hot`. |
| `REDLIB_DEFAULT_COMMENT_SORT` | `confidence` | Default: `confidence`. |
| `REDLIB_DEFAULT_BLUR_SPOILER` | `off` | Default: `off`. |
| `REDLIB_DEFAULT_SHOW_NSFW` | `off` | Default: `off`. |
| `REDLIB_DEFAULT_BLUR_NSFW` | `off` | Default: `off`. |
| `REDLIB_DEFAULT_USE_HLS` | `off` | Default: `off`. |
| `REDLIB_DEFAULT_HIDE_HLS_NOTIFICATION` | `off` | Default: `off`. |
| `REDLIB_DEFAULT_AUTOPLAY_VIDEOS` | `off` | Default: `off`. |
| `REDLIB_DEFAULT_SUBSCRIPTIONS` | `""` | Default: `""`. |
| `REDLIB_DEFAULT_HIDE_AWARDS` | `off` | Default: `off`. |
| `REDLIB_DEFAULT_HIDE_SIDEBAR_AND_SUMMARY` | `off` | Default: `off`. |
| `REDLIB_DEFAULT_DISABLE_VISIT_REDDIT_CONFIRMATION` | `off` | Default: `off`. |
| `REDLIB_DEFAULT_HIDE_SCORE` | `off` | Default: `off`. |
| `REDLIB_DEFAULT_FIXED_NAVBAR` | `on` | Default: `on`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
