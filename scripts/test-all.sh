#!/bin/bash
set -euo pipefail
source "$(dirname "$0")/utils.sh"

log_info "Testing all images..."
echo ""

FAILED=()
SUCCESS=()
SKIPPED=()

while IFS= read -r image; do
    log_step "Testing: $image"

    # Parse to check if image exists
    parse_image_path "$image"

    if ! podman image exists "$FULL_IMAGE"; then
        log_warn "Skipping (not built): $image"
        SKIPPED+=("$image")
        echo ""
        continue
    fi

    if "${REPO_ROOT}/scripts/test.sh" "$image"; then
        SUCCESS+=("$image")
    else
        FAILED+=("$image")
    fi
    echo ""
done < <(get_all_images)

# Summary
echo "======================================"
log_info "Test Summary"
echo "======================================"
echo "  Passed: ${#SUCCESS[@]}"
echo "  Failed: ${#FAILED[@]}"
echo "  Skipped: ${#SKIPPED[@]}"

if [[ ${#FAILED[@]} -gt 0 ]]; then
    echo ""
    log_error "Failed tests:"
    printf '    - %s\n' "${FAILED[@]}"
    exit 1
fi

log_info "All tests passed!"
