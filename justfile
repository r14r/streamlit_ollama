# justfile for building, installing, and deploying streamlit-ollama package

# Clean previous builds
clean:
    rm -rf build dist *.egg-info

# Build source and wheel distributions
build: clean
    python -m build

# Install locally via pip (use --force-reinstall for repeated installs)
install: build
    pip install --force-reinstall dist/*.whl

# Upload package to Test PyPI for testing before live upload
upload-test:
    twine upload --repository-url https://test.pypi.org/legacy/ dist/*

# Upload package to official PyPI
upload: build
    @if [ -z "$PYPI_TOKEN" ]; then \
        echo "Error: PYPI_TOKEN environment variable not set."; \
        exit 1; \
    fi
    twine upload -u __token__ -p "$PYPI_TOKEN" dist/*

# Full release workflow: build and upload to official PyPI
release: clean build upload
