#!/bin/bash
set -euo pipefail
source "$(dirname "$0")/utils.sh"

usage() {
    echo "Usage: $0 <image-path>"
    echo ""
    echo "Validate template files (Containerfile syntax, devcontainer.json schema)"
    echo ""
    echo "Arguments:"
    echo "  image-path    Path to template (e.g., python/3.12/django)"
    echo ""
    echo "Examples:"
    echo "  $0 python/3.12/django"
    echo "  $0 common-tools/base"
    exit 1
}

[[ $# -lt 1 ]] && usage

IMAGE_PATH="$1"
FULL_PATH="${REPO_ROOT}/${IMAGE_PATH}"

ERRORS=0
WARNINGS=0

log_info "Validating: ${IMAGE_PATH}"

# Check Containerfile exists
echo -n "  Checking Containerfile exists... "
if [[ -f "${FULL_PATH}/Containerfile" ]]; then
    echo "OK"
else
    echo "FAILED"
    log_error "Missing Containerfile"
    ((ERRORS++))
fi

# Basic Containerfile syntax check (look for common issues)
if [[ -f "${FULL_PATH}/Containerfile" ]]; then
    echo -n "  Checking Containerfile syntax... "

    # Check for FROM instruction
    if grep -q "^FROM " "${FULL_PATH}/Containerfile"; then
        echo "OK"
    else
        echo "FAILED"
        log_error "Containerfile missing FROM instruction"
        ((ERRORS++))
    fi
fi

# Check devcontainer.json for non-base images
if [[ "$IMAGE_PATH" != "common-tools/base" ]]; then
    echo -n "  Checking devcontainer.json exists... "
    if [[ -f "${FULL_PATH}/devcontainer.json" ]]; then
        echo "OK"
    else
        echo "FAILED"
        log_error "Missing devcontainer.json"
        ((ERRORS++))
    fi

    # Validate JSON syntax
    if [[ -f "${FULL_PATH}/devcontainer.json" ]]; then
        echo -n "  Checking devcontainer.json syntax... "
        if jq empty "${FULL_PATH}/devcontainer.json" 2>/dev/null; then
            echo "OK"
        else
            echo "FAILED"
            log_error "Invalid JSON in devcontainer.json"
            ((ERRORS++))
        fi

        # Check required fields
        echo -n "  Checking devcontainer.json required fields... "
        if jq -e '.image or .build' "${FULL_PATH}/devcontainer.json" >/dev/null 2>&1; then
            echo "OK"
        else
            echo "FAILED"
            log_error "devcontainer.json missing 'image' or 'build' field"
            ((ERRORS++))
        fi
    fi
fi

# Check README exists (warning only)
echo -n "  Checking README.md exists... "
if [[ -f "${FULL_PATH}/README.md" ]]; then
    echo "OK"
else
    echo "MISSING (warning)"
    ((WARNINGS++))
fi

# Summary
echo ""
if [[ $ERRORS -gt 0 ]]; then
    log_error "Validation failed: $ERRORS error(s), $WARNINGS warning(s)"
    exit 1
else
    if [[ $WARNINGS -gt 0 ]]; then
        log_warn "Validation passed with $WARNINGS warning(s)"
    else
        log_info "Validation passed: ${IMAGE_PATH}"
    fi
fi
