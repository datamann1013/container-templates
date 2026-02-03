#!/bin/bash
set -euo pipefail
source "$(dirname "$0")/utils.sh"

log_info "Validating all templates..."
echo ""

FAILED=()
SUCCESS=()

while IFS= read -r image; do
    if "${REPO_ROOT}/scripts/validate.sh" "$image"; then
        SUCCESS+=("$image")
    else
        FAILED+=("$image")
    fi
    echo ""
done < <(get_all_images)

# Summary
echo "======================================"
log_info "Validation Summary"
echo "======================================"
echo "  Passed: ${#SUCCESS[@]}"
echo "  Failed: ${#FAILED[@]}"

if [[ ${#FAILED[@]} -gt 0 ]]; then
    echo ""
    log_error "Failed validations:"
    printf '    - %s\n' "${FAILED[@]}"
    exit 1
fi

log_info "All validations passed!"
