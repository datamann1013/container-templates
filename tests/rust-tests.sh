#!/bin/bash
# Rust specific tests

run_language_tests() {
    local container="$1"
    local version="$2"
    local variant="$3"
    local errors=0

    echo "  Running Rust tests..."

    # Test: Rust is installed
    echo -n "    Rust installed... "
    local rust_version
    rust_version=$(podman exec "$container" rustc --version 2>&1)
    if [[ "$rust_version" == *"rustc"* ]]; then
        echo "OK ($rust_version)"
    else
        echo "FAILED"
        ((errors++))
    fi

    # Test: Correct channel (stable/nightly)
    echo -n "    Rust channel is $version... "
    if [[ "$version" == "nightly" ]]; then
        if [[ "$rust_version" == *"nightly"* ]]; then
            echo "OK"
        else
            echo "FAILED (not nightly)"
            ((errors++))
        fi
    else
        # Stable doesn't have "nightly" in version string
        if [[ "$rust_version" != *"nightly"* ]]; then
            echo "OK"
        else
            echo "FAILED (got nightly, expected stable)"
            ((errors++))
        fi
    fi

    # Test: Cargo is installed
    echo -n "    Cargo installed... "
    if podman exec "$container" cargo --version &>/dev/null; then
        echo "OK"
    else
        echo "FAILED"
        ((errors++))
    fi

    # Test: Can create new project
    echo -n "    Can create new Cargo project... "
    if podman exec -u vscode "$container" bash -c "cd /tmp && cargo new testproject" &>/dev/null; then
        podman exec "$container" rm -rf /tmp/testproject
        echo "OK"
    else
        echo "FAILED"
        ((errors++))
    fi

    # Variant-specific tests
    case "$variant" in
        full)
            echo -n "    rustfmt installed... "
            if podman exec "$container" rustfmt --version &>/dev/null; then
                echo "OK"
            else
                echo "FAILED"
                ((errors++))
            fi

            echo -n "    clippy installed... "
            if podman exec "$container" cargo clippy --version &>/dev/null; then
                echo "OK"
            else
                echo "FAILED"
                ((errors++))
            fi

            echo -n "    rust-analyzer available... "
            if podman exec "$container" which rust-analyzer &>/dev/null; then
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
