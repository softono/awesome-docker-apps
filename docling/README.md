# Docling

Convert documents (PDF, DOCX, PPTX, images, HTML) to Markdown, JSON, and more using AI-powered document processing.

- **Documentation**: https://github.com/DS4SD/docling-serve
- **Category**: `ai`
- **Tags**: ai, document, pdf, ocr, markdown, extraction, ibm, rag, nlp

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir docling && cd docling
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/docling/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/docling/.env.example
   ```

2. **Configure `.env`:**
   ```bash
   cp .env.example .env
   ```
   Open `.env` and customize domains, ports, or credentials. If the file contains any `generate_random_key:<type>|<length>` placeholders, replace them with your own secure random values (for example using `openssl rand -hex 16`).

3. **Start the service:**
   ```bash
   docker compose up -d
   ```

### Method 2: Clone the Full Repository

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh docling
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 docling
   ```

2. **Start the service:**
   ```bash
   cd docling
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
