# Python 3.12 Barebones

Minimal Python 3.12 development environment.

## What's Included

- Python 3.12
- pip (latest)
- venv module
- setuptools, wheel

## VS Code Extensions

- Python (ms-python.python)
- Pylance (ms-python.vscode-pylance)
- Python Debugger (ms-python.debugpy)
- Ruff (charliermarsh.ruff)
- Code Spell Checker

## Usage

Copy the `devcontainer.json` to your project:

```bash
mkdir -p .devcontainer
cp devcontainer.json .devcontainer/
```

Or reference the image directly:

```json
{
  "image": "ghcr.io/datamann1013/devcontainer-python:3.12-barebones"
}
```

## Creating a Virtual Environment

```bash
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

## Customization

To add project-specific packages, create a `Containerfile` in your project:

```dockerfile
FROM ghcr.io/datamann1013/devcontainer-python:3.12-barebones

USER root
RUN pip install your-package --break-system-packages
USER vscode
```
