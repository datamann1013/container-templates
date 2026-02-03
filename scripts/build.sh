#!/bin/bash
set -euo pipefail
source "$(dirname "$0")/utils.sh"

usage() {
    echo "DevContainer Templates Build System"
    echo ""
    echo "Usage: $0 <command> [options]"
    echo ""
    echo "Commands:"
    echo "  validate [path]    Validate templates (all or specific path)"
    echo "  build [path]       Build images (all or specific path)"
    echo "  test [path]        Test images (all or specific path)"
    echo "  push [path]        Push images to registry (all or specific path)"
    echo "  promote <path>     Promote image to versioned tag"
    echo "  release            Full pipeline: validate → build → test → push"
    echo "  clean              Remove all local devcontainer images"
    echo ""
    echo "Options:"
    echo "  --no-cache         Build without cache (for build/release)"
    echo "  --dry-run          Show what would be pushed (for push)"
    echo "  --bump <type>      Version bump type for promote (major|minor|patch)"
    echo ""
    echo "Examples:"
    echo "  $0 validate"
    echo "  $0 build python/3.12/django"
    echo "  $0 build --no-cache"
    echo "  $0 test python/3.12/django"
    echo "  $0 push --dry-run"
    echo "  $0 release"
    echo "  $0 promote python/3.12/django --bump minor"
    exit 1
}

[[ $# -lt 1 ]] && usage

COMMAND="$1"
shift

case "$COMMAND" in
    validate)
        if [[ $# -gt 0 && "$1" != "--"* ]]; then
            "${REPO_ROOT}/scripts/validate.sh" "$1"
        else
            "${REPO_ROOT}/scripts/validate-all.sh"
        fi
        ;;

    build)
        if [[ $# -gt 0 && "$1" != "--"* ]]; then
            "${REPO_ROOT}/scripts/build-image.sh" "$@"
        else
            "${REPO_ROOT}/scripts/build-all.sh" "$@"
        fi
        ;;

    test)
        if [[ $# -gt 0 && "$1" != "--"* ]]; then
            "${REPO_ROOT}/scripts/test.sh" "$1"
        else
            "${REPO_ROOT}/scripts/test-all.sh"
        fi
        ;;

    push)
        if [[ $# -gt 0 && "$1" != "--"* ]]; then
            "${REPO_ROOT}/scripts/push.sh" "$@"
        else
            "${REPO_ROOT}/scripts/push-all.sh" "$@"
        fi
        ;;

    promote)
        if [[ $# -lt 1 ]]; then
            log_error "promote requires an image path"
            usage
        fi
        "${REPO_ROOT}/scripts/promote.sh" "$@"
        ;;

    release)
        log_info "Starting full release pipeline..."
        echo ""

        log_step "Step 1/4: Validating templates..."
        "${REPO_ROOT}/scripts/validate-all.sh"
        echo ""

        log_step "Step 2/4: Building images..."
        "${REPO_ROOT}/scripts/build-all.sh" "$@"
        echo ""

        log_step "Step 3/4: Testing images..."
        "${REPO_ROOT}/scripts/test-all.sh"
        echo ""

        log_step "Step 4/4: Pushing images..."
        "${REPO_ROOT}/scripts/push-all.sh"
        echo ""

        log_info "Release pipeline complete!"
        ;;

    clean)
        log_info "Removing local devcontainer images..."
        podman images --format "{{.Repository}}:{{.Tag}}" | \
            grep "devcontainer-" | \
            xargs -r podman rmi -f
        log_info "Cleanup complete"
        ;;

    *)
        log_error "Unknown command: $COMMAND"
        usage
        ;;
esac
