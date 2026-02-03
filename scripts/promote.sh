#!/bin/bash
set -euo pipefail
source "$(dirname "$0")/utils.sh"

usage() {
    echo "Usage: $0 <image-path> [--bump major|minor|patch]"
    echo ""
    echo "Promote current image to a versioned tag"
    echo "This tags the current image with a semantic version and updates versions.yaml"
    echo ""
    echo "Arguments:"
    echo "  image-path         Path to template (e.g., python/3.12/django)"
    echo "  --bump <type>      Version bump type (default: patch)"
    echo "                     major: 1.0.0 → 2.0.0"
    echo "                     minor: 1.0.0 → 1.1.0"
    echo "                     patch: 1.0.0 → 1.0.1"
    echo ""
    echo "Examples:"
    echo "  $0 python/3.12/django"
    echo "  $0 python/3.12/django --bump minor"
    exit 1
}

[[ $# -lt 1 ]] && usage

IMAGE_PATH="$1"
BUMP_TYPE="patch"

# Parse arguments
shift
while [[ $# -gt 0 ]]; do
    case "$1" in
        --bump)
            BUMP_TYPE="$2"
            shift 2
            ;;
        *)
            usage
            ;;
    esac
done

check_registry_auth

# Parse image path
parse_image_path "$IMAGE_PATH"

# Determine YAML path for version lookup
if [[ "$LANGUAGE" == "common-tools" ]]; then
    YAML_KEY="devcontainer-base"
    YAML_PATH=".\"${YAML_KEY}\".current"
else
    YAML_KEY="${IMAGE_NAME}"
    YAML_PATH=".\"${YAML_KEY}\".\"${IMAGE_TAG}\".current"
fi

# Get current version
VERSIONS_FILE="${REPO_ROOT}/config/versions.yaml"
CURRENT_VERSION=$(yq eval "$YAML_PATH" "$VERSIONS_FILE" 2>/dev/null || echo "null")

if [[ "$CURRENT_VERSION" == "null" || -z "$CURRENT_VERSION" ]]; then
    CURRENT_VERSION="0.0.0"
    log_info "No existing version found, starting from 0.0.0"
fi

# Calculate new version
NEW_VERSION=$(bump_version "$CURRENT_VERSION" "$BUMP_TYPE")

# Create versioned tag
VERSIONED_IMAGE="${REGISTRY}/${IMAGE_NAME}:${IMAGE_TAG}-v${NEW_VERSION}"

log_info "Promoting: ${FULL_IMAGE}"
log_info "  Current version: ${CURRENT_VERSION}"
log_info "  New version: ${NEW_VERSION}"
log_info "  Versioned tag: ${VERSIONED_IMAGE}"

# Tag the image
podman tag "${FULL_IMAGE}" "${VERSIONED_IMAGE}"

# Push versioned image
log_info "Pushing versioned image..."
podman push "${VERSIONED_IMAGE}"

# Update versions.yaml
log_info "Updating versions.yaml..."
if [[ "$LANGUAGE" == "common-tools" ]]; then
    yq eval -i ".\"${YAML_KEY}\".current = \"${NEW_VERSION}\"" "$VERSIONS_FILE"
    yq eval -i ".\"${YAML_KEY}\".latest_build = \"$(date +%Y-%m-%d)\"" "$VERSIONS_FILE"
else
    yq eval -i ".\"${YAML_KEY}\".\"${IMAGE_TAG}\".current = \"${NEW_VERSION}\"" "$VERSIONS_FILE"
    yq eval -i ".\"${YAML_KEY}\".\"${IMAGE_TAG}\".latest_build = \"$(date +%Y-%m-%d)\"" "$VERSIONS_FILE"
fi

echo ""
log_info "Promotion complete!"
log_info "  Tagged: ${VERSIONED_IMAGE}"
log_info "  Updated: config/versions.yaml"
