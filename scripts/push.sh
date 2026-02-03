#!/bin/bash
set -euo pipefail
source "$(dirname "$0")/utils.sh"

usage() {
    echo "Usage: $0 <image-path> [--dry-run]"
    echo ""
    echo "Push a single image to the container registry"
    echo ""
    echo "Arguments:"
    echo "  image-path    Path to template (e.g., python/3.12/django)"
    echo "  --dry-run     Show what would be pushed without pushing"
    echo ""
    echo "Examples:"
    echo "  $0 python/3.12/django"
    echo "  $0 common-tools/base --dry-run"
    exit 1
}

[[ $# -lt 1 ]] && usage

IMAGE_PATH="$1"
DRY_RUN="${2:-}"

# Parse image path to get name and tag
parse_image_path "$IMAGE_PATH"

if [[ "$DRY_RUN" == "--dry-run" ]]; then
    log_info "[DRY-RUN] Would push: ${FULL_IMAGE}"
    exit 0
fi

check_registry_auth

log_info "Pushing: ${FULL_IMAGE}"

podman push "${FULL_IMAGE}"

log_info "Successfully pushed: ${FULL_IMAGE}"
