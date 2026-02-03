#!/bin/bash
set -euo pipefail
source "$(dirname "$0")/utils.sh"

usage() {
    echo "Usage: $0 <image-path> [--no-cache]"
    echo ""
    echo "Build a single container image"
    echo ""
    echo "Arguments:"
    echo "  image-path    Path to template (e.g., python/3.12/django)"
    echo "  --no-cache    Build without using cache"
    echo ""
    echo "Examples:"
    echo "  $0 python/3.12/django"
    echo "  $0 common-tools/base --no-cache"
    exit 1
}

[[ $# -lt 1 ]] && usage

IMAGE_PATH="$1"
NO_CACHE="${2:-}"
FULL_PATH="${REPO_ROOT}/${IMAGE_PATH}"

# Validate path
if [[ ! -f "${FULL_PATH}/Containerfile" ]]; then
    log_error "Containerfile not found at ${FULL_PATH}"
    exit 1
fi

# Parse image path to get name and tag
parse_image_path "$IMAGE_PATH"

log_info "Building: ${FULL_IMAGE}"
log_info "Context: ${FULL_PATH}"

BUILD_ARGS=()
[[ "$NO_CACHE" == "--no-cache" ]] && BUILD_ARGS+=("--no-cache")

# Build the image
podman build \
    "${BUILD_ARGS[@]}" \
    --tag "${FULL_IMAGE}" \
    --file "${FULL_PATH}/Containerfile" \
    "${FULL_PATH}"

log_info "Successfully built: ${FULL_IMAGE}"
