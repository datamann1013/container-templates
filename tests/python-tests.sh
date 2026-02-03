#!/bin/bash
# Python-specific tests

run_language_tests() {
    local container="$1"
    local version="$2"
    local variant="$3"
    local errors=0

    echo "  Running Python tests..."

    # Test: Python is installed and correct version
    echo -n "    Python version matches $version... "
    local py_version
    py_version=$(podman exec "$container" python3 --version 2>&1)
    if [[ "$py_version" == *"$version"* ]]; then
        echo "OK ($py_version)"
    else
        echo "FAILED (got: $py_version)"
        ((errors++))
    fi

    # Test: pip is installed
    echo -n "    pip installed... "
    if podman exec "$container" pip3 --version &>/dev/null; then
        echo "OK"
    else
        echo "FAILED"
        ((errors++))
    fi

    # Test: venv module available
    echo -n "    venv module available... "
    if podman exec "$container" python3 -m venv --help &>/dev/null; then
        echo "OK"
    else
        echo "FAILED"
        ((errors++))
    fi

    # Variant-specific tests
    case "$variant" in
        django)
            echo -n "    Django installed... "
            if podman exec "$container" python3 -c "import django; print(django.VERSION)" &>/dev/null; then
                echo "OK"
            else
                echo "FAILED"
                ((errors++))
            fi

            echo -n "    Django REST framework installed... "
            if podman exec "$container" python3 -c "import rest_framework" &>/dev/null; then
                echo "OK"
            else
                echo "FAILED"
                ((errors++))
            fi

            echo -n "    psycopg2 (PostgreSQL) installed... "
            if podman exec "$container" python3 -c "import psycopg2" &>/dev/null; then
                echo "OK"
            else
                echo "FAILED"
                ((errors++))
            fi
            ;;

        fastapi)
            echo -n "    FastAPI installed... "
            if podman exec "$container" python3 -c "import fastapi" &>/dev/null; then
                echo "OK"
            else
                echo "FAILED"
                ((errors++))
            fi

            echo -n "    Uvicorn installed... "
            if podman exec "$container" python3 -c "import uvicorn" &>/dev/null; then
                echo "OK"
            else
                echo "FAILED"
                ((errors++))
            fi

            echo -n "    SQLAlchemy installed... "
            if podman exec "$container" python3 -c "import sqlalchemy" &>/dev/null; then
                echo "OK"
            else
                echo "FAILED"
                ((errors++))
            fi
            ;;

        data-science)
            echo -n "    NumPy installed... "
            if podman exec "$container" python3 -c "import numpy" &>/dev/null; then
                echo "OK"
            else
                echo "FAILED"
                ((errors++))
            fi

            echo -n "    Pandas installed... "
            if podman exec "$container" python3 -c "import pandas" &>/dev/null; then
                echo "OK"
            else
                echo "FAILED"
                ((errors++))
            fi

            echo -n "    Matplotlib installed... "
            if podman exec "$container" python3 -c "import matplotlib" &>/dev/null; then
                echo "OK"
            else
                echo "FAILED"
                ((errors++))
            fi

            echo -n "    scikit-learn installed... "
            if podman exec "$container" python3 -c "import sklearn" &>/dev/null; then
                echo "OK"
            else
                echo "FAILED"
                ((errors++))
            fi

            echo -n "    Jupyter installed... "
            if podman exec "$container" jupyter --version &>/dev/null; then
                echo "OK"
            else
                echo "FAILED"
                ((errors++))
            fi
            ;;

        barebones)
            # No additional tests for barebones
            echo "    (no variant-specific tests for barebones)"
            ;;
    esac

    if [[ $errors -gt 0 ]]; then
        return 1
    fi
    return 0
}
