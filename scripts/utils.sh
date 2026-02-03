#!/bin/bash
set -euo pipefail

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Registry configuration - change this to your org
REGISTRY="${REGISTRY:-ghcr.io/datamann1013}"
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# Logging functions
log_info() { echo -e "${GREEN}[INFO]${NC} $1"; }
log_warn() { echo -e "${YELLOW}[WARN]${NC} $1"; }
log_error() { echo -e "${RED}[ERROR]${NC} $1"; }
log_step() { echo -e "${BLUE}[STEP]${NC} $1"; }

# Check if logged into registry
check_registry_auth() {
    if ! podman login --get-login "$REGISTRY" &>/dev/null; then
        log_error "Not logged into $REGISTRY"
        log_info "Run: podman login $REGISTRY"
        exit 1
    fi
}

# Check required tools
check_dependencies() {
    local missing=()

    command -v podman &>/dev/null || missing+=("podman")
    command -v jq &>/dev/null || missing+=("jq")
    command -v yq &>/dev/null || missing+=("yq")

    if [[ ${#missing[@]} -gt 0 ]]; then
        log_error "Missing required tools: ${missing[*]}"
        log_info "Install with: sudo apt install ${missing[*]} OR brew install ${missing[*]}"
        exit 1
    fi
}

# Get image name and tag from path
# python/3.12/django → devcontainer-python:3.12-django
parse_image_path() {
    local image_path="$1"

    LANGUAGE=$(echo "$image_path" | cut -d'/' -f1)
    VERSION=$(echo "$image_path" | cut -d'/' -f2)
    VARIANT=$(echo "$image_path" | cut -d'/' -f3)

    if [[ "$LANGUAGE" == "common-tools" ]]; then
        IMAGE_NAME="devcontainer-base"
        IMAGE_TAG="latest"
    else
        IMAGE_NAME="devcontainer-${LANGUAGE}"
        IMAGE_TAG="${VERSION}-${VARIANT}"
    fi

    FULL_IMAGE="${REGISTRY}/${IMAGE_NAME}:${IMAGE_TAG}"
}

# List of all images in build order (dependencies first)
get_all_images() {
    echo "common-tools/base"
    echo "python/3.12/barebones"
    echo "python/3.12/django"
    echo "python/3.12/fastapi"
    echo "python/3.12/data-science"
    echo "python/3.11/barebones"
    echo "python/3.11/django"
    echo "python/3.11/fastapi"
    echo "python/3.11/data-science"
    echo "csharp/net8/barebones"
    echo "csharp/net8/webapi"
    echo "csharp/net7/barebones"
    echo "csharp/net7/webapi"
    echo "react/node-20/barebones"
    echo "react/node-20/typescript-vite"
    echo "react/node-18/barebones"
    echo "react/node-18/typescript-vite"
    echo "vue/node-20/barebones"
    echo "vue/node-20/typescript-vite"
    echo "vue/node-18/barebones"
    echo "vue/node-18/typescript-vite"
    echo "java/21/barebones"
    echo "java/21/spring-boot"
    echo "java/21/maven"
    echo "java/17/barebones"
    echo "java/17/spring-boot"
    echo "java/17/maven"
    echo "rust/stable/barebones"
    echo "rust/stable/full"
    echo "rust/nightly/barebones"
}

# Bump semantic version
bump_version() {
    local current="$1"
    local bump_type="$2"

    IFS='.' read -r major minor patch <<< "$current"

    case "$bump_type" in
        major) echo "$((major + 1)).0.0" ;;
        minor) echo "${major}.$((minor + 1)).0" ;;
        patch) echo "${major}.${minor}.$((patch + 1))" ;;
        *) log_error "Invalid bump type: $bump_type"; exit 1 ;;
    esac
}
