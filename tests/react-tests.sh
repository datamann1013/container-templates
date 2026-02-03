#!/bin/bash
# React / Node.js specific tests

run_language_tests() {
    local container="$1"
    local version="$2"
    local variant="$3"
    local errors=0

    echo "  Running React / Node.js tests..."

    # Extract Node version number (node-20 -> 20, node-18 -> 18)
    local node_version="${version//node-/}"

    # Test: Node.js is installed and correct version
    echo -n "    Node.js version matches $node_version... "
    local actual_version
    actual_version=$(podman exec "$container" node --version 2>&1)
    if [[ "$actual_version" == "v$node_version"* ]]; then
        echo "OK ($actual_version)"
    else
        echo "FAILED (got: $actual_version)"
        ((errors++))
    fi

    # Test: npm is installed
    echo -n "    npm installed... "
    if podman exec "$container" npm --version &>/dev/null; then
        echo "OK"
    else
        echo "FAILED"
        ((errors++))
    fi

    # Test: npx is available
    echo -n "    npx available... "
    if podman exec "$container" npx --version &>/dev/null; then
        echo "OK"
    else
        echo "FAILED"
        ((errors++))
    fi

    # Variant-specific tests
    case "$variant" in
        typescript-vite)
            echo -n "    TypeScript installed globally... "
            if podman exec "$container" tsc --version &>/dev/null; then
                echo "OK"
            else
                echo "FAILED"
                ((errors++))
            fi

            echo -n "    Can create Vite React project... "
            if podman exec -u vscode "$container" bash -c "cd /tmp && npm create vite@latest test-react -- --template react-ts -y" &>/dev/null; then
                podman exec "$container" rm -rf /tmp/test-react
                echo "OK"
            else
                echo "FAILED"
                ((errors++))
            fi
            ;;

        barebones)
            echo "    (no variant-specific tests for barebones)"
            ;;
    esac

    if [[ $errors -gt 0 ]]; then
        return 1
    fi
    return 0
}
