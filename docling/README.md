# Docling

Convert documents (PDF, DOCX, PPTX, images, HTML) to Markdown, JSON, and more using AI-powered document processing.

- **Documentation**: https://github.com/DS4SD/docling-serve
- **Category**: `ai`
- **Tags**: ai, document, pdf, ocr, markdown, extraction, ibm, rag, nlp

## Getting Started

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
