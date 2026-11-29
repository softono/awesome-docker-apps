# Docling

Convert documents (PDF, DOCX, PPTX, images, HTML) to Markdown, JSON, and more using AI-powered document processing.

- **Documentation**: https://github.com/DS4SD/docling-serve
- **Category**: `ai`
- **Tags**: ai, document, pdf, ocr, markdown, extraction, ibm, rag, nlp

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir docling && cd docling
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/docling/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/docling/.env.example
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
| `docling-serve` | `ghcr.io/docling-project/docling-serve-cpu:v1.38.2` | `127.0.0.1:5001:5001` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `DOCLING_SERVE_ENABLE_UI` | `true` | Default: `true`. |
| `DOCLING_SERVE_LOG_LEVEL` | `WARNING` | Default: `WARNING`. |
| `DOCLING_NUM_THREADS` | `4` | Default: `4`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
