#!/bin/bash
set -euo pipefail
source "$(dirname "$0")/utils.sh"

NO_CACHE="${1:-}"

log_info "Building all images in dependency order..."
echo ""

FAILED=()
SUCCESS=()

while IFS= read -r image; do
    log_step "Building: $image"
    if "${REPO_ROOT}/scripts/build-image.sh" "$image" "$NO_CACHE"; then
        SUCCESS+=("$image")
    else
        log_error "Failed to build: $image"
        FAILED+=("$image")
    fi
    echo ""
done < <(get_all_images)

# Summary
echo "======================================"
log_info "Build Summary"
echo "======================================"
echo "  Successful: ${#SUCCESS[@]}"
echo "  Failed: ${#FAILED[@]}"

if [[ ${#FAILED[@]} -gt 0 ]]; then
    echo ""
    log_error "Failed images:"
    printf '    - %s\n' "${FAILED[@]}"
    exit 1
fi

log_info "All images built successfully!"
