#!/bin/bash
# Common tests run on ALL devcontainer images
# These verify the base requirements every container must meet

run_common_tests() {
    local container="$1"
    local errors=0

    echo "  Running common tests..."

    # Test: vscode user exists
    echo -n "    vscode user exists... "
    if podman exec "$container" id vscode &>/dev/null; then
        echo "OK"
    else
        echo "FAILED"
        ((errors++))
    fi

    # Test: vscode user has UID 1000
    echo -n "    vscode user has UID 1000... "
    local uid
    uid=$(podman exec "$container" id -u vscode 2>/dev/null)
    if [[ "$uid" == "1000" ]]; then
        echo "OK"
    else
        echo "FAILED (got UID: $uid)"
        ((errors++))
    fi

    # Test: vscode user can sudo without password
    echo -n "    vscode has passwordless sudo... "
    if podman exec -u vscode "$container" sudo -n true 2>/dev/null; then
        echo "OK"
    else
        echo "FAILED"
        ((errors++))
    fi

    # Test: /workspace directory exists
    echo -n "    /workspace directory exists... "
    if podman exec "$container" test -d /workspace; then
        echo "OK"
    else
        echo "FAILED"
        ((errors++))
    fi

    # Test: /workspace is writable by vscode
    echo -n "    /workspace is writable by vscode... "
    if podman exec -u vscode "$container" touch /workspace/.test-write 2>/dev/null; then
        podman exec "$container" rm -f /workspace/.test-write
        echo "OK"
    else
        echo "FAILED"
        ((errors++))
    fi

    # Test: git is installed
    echo -n "    git installed... "
    if podman exec "$container" git --version &>/dev/null; then
        echo "OK"
    else
        echo "FAILED"
        ((errors++))
    fi

    # Test: curl is installed
    echo -n "    curl installed... "
    if podman exec "$container" curl --version &>/dev/null; then
        echo "OK"
    else
        echo "FAILED"
        ((errors++))
    fi

    # Test: wget is installed
    echo -n "    wget installed... "
    if podman exec "$container" wget --version &>/dev/null; then
        echo "OK"
    else
        echo "FAILED"
        ((errors++))
    fi

    # Test: bash is the default shell or available
    echo -n "    bash available... "
    if podman exec "$container" bash --version &>/dev/null; then
        echo "OK"
    else
        echo "FAILED"
        ((errors++))
    fi

    if [[ $errors -gt 0 ]]; then
        return 1
    fi
    return 0
}
