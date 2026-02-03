#!/bin/bash
# Java specific tests

run_language_tests() {
    local container="$1"
    local version="$2"
    local variant="$3"
    local errors=0

    echo "  Running Java tests..."

    # Test: Java is installed and correct version
    echo -n "    Java version matches $version... "
    local java_version
    java_version=$(podman exec "$container" java -version 2>&1 | head -1)
    if [[ "$java_version" == *"$version"* ]]; then
        echo "OK"
    else
        echo "FAILED (got: $java_version)"
        ((errors++))
    fi

    # Test: javac is installed
    echo -n "    javac (JDK) installed... "
    if podman exec "$container" javac -version &>/dev/null; then
        echo "OK"
    else
        echo "FAILED"
        ((errors++))
    fi

    # Test: JAVA_HOME is set
    echo -n "    JAVA_HOME is set... "
    if podman exec "$container" bash -c '[[ -n "$JAVA_HOME" ]]'; then
        echo "OK"
    else
        echo "FAILED"
        ((errors++))
    fi

    # Variant-specific tests
    case "$variant" in
        maven)
            echo -n "    Maven installed... "
            if podman exec "$container" mvn --version &>/dev/null; then
                echo "OK"
            else
                echo "FAILED"
                ((errors++))
            fi

            echo -n "    Can create Maven project... "
            if podman exec -u vscode "$container" bash -c "cd /tmp && mvn archetype:generate -DgroupId=com.test -DartifactId=testapp -DarchetypeArtifactId=maven-archetype-quickstart -DinteractiveMode=false" &>/dev/null; then
                podman exec "$container" rm -rf /tmp/testapp
                echo "OK"
            else
                echo "FAILED"
                ((errors++))
            fi
            ;;

        spring-boot)
            echo -n "    Maven installed... "
            if podman exec "$container" mvn --version &>/dev/null; then
                echo "OK"
            else
                echo "FAILED"
                ((errors++))
            fi

            echo -n "    Spring Boot CLI available... "
            if podman exec "$container" spring --version &>/dev/null; then
                echo "OK"
            else
                # Spring CLI is optional, just warn
                echo "NOT INSTALLED (optional)"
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
