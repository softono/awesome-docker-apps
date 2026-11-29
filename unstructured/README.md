# Unstructured

Unstructured provides a platform and tools to ingest and process unstructured documents for Retrieval Augmented Generation (RAG) and model fine-tuning.

- **Documentation**: https://github.com/Unstructured-IO/unstructured-api?tab=readme-ov-file#--general-pre-processing-pipeline-for-documents
- **Category**: `ai`
- **Tags**: workflow, orchestration, data-pipeline, python, data, machine-learning, data-science, nlp, unstructured, ocr, data-extraction

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh unstructured
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 unstructured
   ```

2. **Start the service:**
   ```bash
   cd unstructured
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `unstructured` | `downloads.unstructured.io/unstructured-io/unstructured-api:0.1.16` | `127.0.0.1:8000:8000` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_PASSWORD_APIKEY` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
