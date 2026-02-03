#!/bin/bash
# C# / .NET specific tests

run_language_tests() {
    local container="$1"
    local version="$2"
    local variant="$3"
    local errors=0

    echo "  Running C# / .NET tests..."

    # Extract major version number (net8 -> 8, net7 -> 7)
    local dotnet_version="${version//net/}"

    # Test: dotnet SDK is installed and correct version
    echo -n "    .NET SDK version matches $dotnet_version... "
    local sdk_version
    sdk_version=$(podman exec "$container" dotnet --version 2>&1)
    if [[ "$sdk_version" == "$dotnet_version"* ]]; then
        echo "OK ($sdk_version)"
    else
        echo "FAILED (got: $sdk_version)"
        ((errors++))
    fi

    # Test: dotnet CLI works
    echo -n "    dotnet CLI functional... "
    if podman exec "$container" dotnet --list-sdks &>/dev/null; then
        echo "OK"
    else
        echo "FAILED"
        ((errors++))
    fi

    # Test: Can create new project
    echo -n "    Can create new console project... "
    if podman exec -u vscode "$container" bash -c "cd /tmp && dotnet new console -n testapp -o /tmp/testapp" &>/dev/null; then
        podman exec "$container" rm -rf /tmp/testapp
        echo "OK"
    else
        echo "FAILED"
        ((errors++))
    fi

    # Variant-specific tests
    case "$variant" in
        webapi)
            echo -n "    ASP.NET Core templates available... "
            if podman exec "$container" dotnet new webapi --help &>/dev/null; then
                echo "OK"
            else
                echo "FAILED"
                ((errors++))
            fi

            echo -n "    Can create Web API project... "
            if podman exec -u vscode "$container" bash -c "dotnet new webapi -n testapi -o /tmp/testapi" &>/dev/null; then
                podman exec "$container" rm -rf /tmp/testapi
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
