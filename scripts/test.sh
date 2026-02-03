#!/bin/bash
set -euo pipefail
source "$(dirname "$0")/utils.sh"

usage() {
    echo "Usage: $0 <image-path>"
    echo ""
    echo "Run tests against a built image"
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

# Parse image path
parse_image_path "$IMAGE_PATH"

# Create unique container name
CONTAINER_NAME="test-${IMAGE_NAME}-${IMAGE_TAG//[:.]/-}-$$"

log_info "Testing: ${FULL_IMAGE}"

# Cleanup function
cleanup() {
    log_info "Cleaning up test container..."
    podman rm -f "$CONTAINER_NAME" 2>/dev/null || true
}
trap cleanup EXIT

# Check image exists locally
if ! podman image exists "$FULL_IMAGE"; then
    log_error "Image not found locally: $FULL_IMAGE"
    log_info "Build it first with: ./scripts/build-image.sh $IMAGE_PATH"
    exit 1
fi

# Start container
log_info "Starting test container..."
podman run -d --name "$CONTAINER_NAME" "$FULL_IMAGE" sleep infinity

# Run common tests
log_info "Running common tests..."
source "${REPO_ROOT}/tests/common-tests.sh"
if ! run_common_tests "$CONTAINER_NAME"; then
    log_error "Common tests failed"
    exit 1
fi

# Run language-specific tests
TEST_FILE="${REPO_ROOT}/tests/${LANGUAGE}-tests.sh"
if [[ -f "$TEST_FILE" ]]; then
    log_info "Running ${LANGUAGE}-specific tests..."
    source "$TEST_FILE"
    if ! run_language_tests "$CONTAINER_NAME" "$VERSION" "$VARIANT"; then
        log_error "${LANGUAGE} tests failed"
        exit 1
    fi
fi

echo ""
log_info "All tests passed: ${FULL_IMAGE}"
