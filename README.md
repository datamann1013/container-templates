# DevContainer Templates

Centralized repository of reusable, customizable DevContainer templates for multiple languages and frameworks. Built for Podman with VS Code.

## Quick Start

1. Choose a template from the [Available Templates](#available-templates) table
2. Copy the `devcontainer.json` to your project's `.devcontainer/` folder
3. Open in VS Code and select "Reopen in Container"

```bash
# Example: Using Python 3.12 Django
mkdir -p .devcontainer
curl -o .devcontainer/devcontainer.json \
  https://raw.githubusercontent.com/your-org/container-templates/main/python/3.12/django/devcontainer.json
```

## Available Templates

| Language | Version | Variant | Image Tag | Description |
|----------|---------|---------|-----------|-------------|
| **Python** | 3.12 | barebones | `python:3.12-barebones` | Minimal Python with pip |
| | 3.12 | django | `python:3.12-django` | Django + DRF + PostgreSQL |
| | 3.12 | fastapi | `python:3.12-fastapi` | FastAPI + SQLAlchemy |
| | 3.12 | data-science | `python:3.12-data-science` | NumPy, Pandas, Jupyter |
| | 3.11 | barebones | `python:3.11-barebones` | Minimal Python with pip |
| | 3.11 | django | `python:3.11-django` | Django + DRF + PostgreSQL |
| | 3.11 | fastapi | `python:3.11-fastapi` | FastAPI + SQLAlchemy |
| | 3.11 | data-science | `python:3.11-data-science` | NumPy, Pandas, Jupyter |
| **C#** | .NET 8 | barebones | `csharp:net8-barebones` | .NET 8 SDK |
| | .NET 8 | webapi | `csharp:net8-webapi` | ASP.NET Core + EF |
| | .NET 7 | barebones | `csharp:net7-barebones` | .NET 7 SDK |
| | .NET 7 | webapi | `csharp:net7-webapi` | ASP.NET Core + EF |
| **React** | Node 20 | barebones | `react:node20-barebones` | Node.js 20 + npm |
| | Node 20 | typescript-vite | `react:node20-typescript-vite` | TypeScript + Vite |
| | Node 18 | barebones | `react:node18-barebones` | Node.js 18 + npm |
| | Node 18 | typescript-vite | `react:node18-typescript-vite` | TypeScript + Vite |
| **Vue** | Node 20 | barebones | `vue:node20-barebones` | Node.js 20 + npm |
| | Node 20 | typescript-vite | `vue:node20-typescript-vite` | Vue 3 + TypeScript |
| | Node 18 | barebones | `vue:node18-barebones` | Node.js 18 + npm |
| | Node 18 | typescript-vite | `vue:node18-typescript-vite` | Vue 3 + TypeScript |
| **Java** | 21 | barebones | `java:21-barebones` | OpenJDK 21 |
| | 21 | maven | `java:21-maven` | OpenJDK 21 + Maven |
| | 21 | spring-boot | `java:21-spring-boot` | Spring Boot + Maven |
| | 17 | barebones | `java:17-barebones` | OpenJDK 17 |
| | 17 | maven | `java:17-maven` | OpenJDK 17 + Maven |
| | 17 | spring-boot | `java:17-spring-boot` | Spring Boot + Maven |
| **Rust** | stable | barebones | `rust:stable-barebones` | Rust + Cargo |
| | stable | full | `rust:stable-full` | Rust + tools + common libs |
| | nightly | barebones | `rust:nightly-barebones` | Rust nightly |

## Image Naming

All images are hosted on GitHub Container Registry:

```
ghcr.io/datamann1013/devcontainer-{language}:{version}-{variant}
```

Examples:
- `ghcr.io/datamann1013/devcontainer-python:3.12-django`
- `ghcr.io/datamann1013/devcontainer-react:node20-typescript-vite`
- `ghcr.io/datamann1013/devcontainer-rust:stable-full`

## Repository Structure

```
container-templates/
├── scripts/                 # Build system
│   ├── build.sh            # Main entry point
│   ├── build-image.sh      # Build single image
│   ├── validate.sh         # Validate templates
│   ├── test.sh             # Test images
│   └── promote.sh          # Version management
├── tests/                   # Test scripts
├── config/                  # Configuration
│   ├── images.yaml         # Image definitions
│   └── versions.yaml       # Version tracking
├── common-tools/           # Base image
│   └── base/
└── {language}/             # Language templates
    └── {version}/
        └── {variant}/
            ├── Containerfile
            ├── devcontainer.json
            └── README.md
```

## Building Images

### Prerequisites

- Podman
- jq
- yq

### Build Commands

```bash
# Build everything
./scripts/build.sh release

# Build specific image
./scripts/build.sh build python/3.12/django

# Validate templates
./scripts/build.sh validate

# Test an image
./scripts/build.sh test python/3.12/django

# Push to registry
./scripts/build.sh push python/3.12/django

# Full release pipeline
./scripts/build.sh release
```

### Build Options

```bash
# Build without cache
./scripts/build.sh build --no-cache

# Dry-run push
./scripts/build.sh push --dry-run

# Clean local images
./scripts/build.sh clean
```

## Version Management

Images use semantic versioning:
- `:latest` - Current version
- `:1.0.0` - Specific version (created when promoting)

To promote a new version:

```bash
# Patch bump (1.0.0 → 1.0.1)
./scripts/build.sh promote python/3.12/django

# Minor bump (1.0.0 → 1.1.0)
./scripts/build.sh promote python/3.12/django --bump minor

# Major bump (1.0.0 → 2.0.0)
./scripts/build.sh promote python/3.12/django --bump major
```

## Using Templates

### Direct Image Reference

```json
{
  "image": "ghcr.io/datamann1013/devcontainer-python:3.12-django",
  "remoteUser": "vscode"
}
```

### Extending an Image

Create a custom `Containerfile`:

```dockerfile
FROM ghcr.io/datamann1013/devcontainer-python:3.12-django

USER root
RUN pip install my-custom-package --break-system-packages
USER vscode
```

And reference it in `devcontainer.json`:

```json
{
  "build": {
    "dockerfile": "Containerfile"
  },
  "remoteUser": "vscode"
}
```

## Podman Configuration

All templates are configured for Podman with rootless containers:

```json
{
  "runArgs": ["--userns=keep-id"],
  "containerUser": "vscode",
  "updateRemoteUserUID": true
}
```

## Common Features

All images include:
- Non-root `vscode` user (UID 1000)
- Passwordless sudo
- `/workspace` directory
- git, curl, wget, vim, nano
- bash with completion

## Contributing

1. Create a new template directory following the structure
2. Include `Containerfile`, `devcontainer.json`, and `README.md`
3. Add the image to `config/images.yaml`
4. Run validation: `./scripts/build.sh validate`
5. Test locally: `./scripts/build.sh build && ./scripts/build.sh test`

## License

MIT
