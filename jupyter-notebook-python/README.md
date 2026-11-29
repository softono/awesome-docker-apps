# Jupyter Notebook Python

Jupyter Notebook is an open-source web application that allows you to create and share documents that contain live code, equations, visualizations, and narrative text.

- **Documentation**: https://jupyter.org/
- **Category**: `devtools`
- **Tags**: notebook, python, data, analysis

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir jupyter-notebook-python && cd jupyter-notebook-python
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/jupyter-notebook-python/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/jupyter-notebook-python/.env.example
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
