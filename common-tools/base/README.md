# DevContainer Base Image

The foundation image for all devcontainer templates.

## What's Included

### Tools
- **Version Control**: git, git-lfs
- **Network**: curl, wget, openssh-client
- **Shells**: bash (with completion), zsh
- **Editors**: vim, nano
- **Utilities**: jq, less, htop, procps, zip, unzip
- **Build Tools**: build-essential, pkg-config

### User Configuration
- User: `vscode` (UID 1000)
- Passwordless sudo enabled
- Workspace: `/workspace`

### Locale
- `en_US.UTF-8`

## Usage

This image is not typically used directly. It serves as the base for all language-specific images.

If you need to use it directly:

```json
{
  "image": "ghcr.io/datamann1013/devcontainer-base:latest",
  "remoteUser": "vscode"
}
```

## Building Locally

```bash
cd container-templates
./scripts/build.sh build common-tools/base
```
