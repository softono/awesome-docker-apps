# Jupyter Notebook Python

Jupyter Notebook is an open-source web application that allows you to create and share documents that contain live code, equations, visualizations, and narrative text.

- **Documentation**: https://jupyter.org/
- **Category**: `devtools`
- **Tags**: notebook, python, data, analysis

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh jupyter-notebook-python
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 jupyter-notebook-python
   ```

2. **Start the service:**
   ```bash
   cd jupyter-notebook-python
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `jupyter-notebook-python` | `quay.io/jupyter/base-notebook:2026-11-16` | `127.0.0.1:8888:8888` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
