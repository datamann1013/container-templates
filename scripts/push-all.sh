#!/bin/bash
set -euo pipefail
source "$(dirname "$0")/utils.sh"

DRY_RUN="${1:-}"

check_registry_auth

log_info "Pushing all images..."
echo ""

FAILED=()
SUCCESS=()

while IFS= read -r image; do
    log_step "Pushing: $image"
    if "${REPO_ROOT}/scripts/push.sh" "$image" "$DRY_RUN"; then
        SUCCESS+=("$image")
    else
        log_error "Failed to push: $image"
        FAILED+=("$image")
    fi
done < <(get_all_images)

# Summary
echo ""
echo "======================================"
log_info "Push Summary"
echo "======================================"
echo "  Successful: ${#SUCCESS[@]}"
echo "  Failed: ${#FAILED[@]}"

if [[ ${#FAILED[@]} -gt 0 ]]; then
    echo ""
    log_error "Failed images:"
    printf '    - %s\n' "${FAILED[@]}"
    exit 1
fi

log_info "All images pushed successfully!"
