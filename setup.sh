#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2024 RepRep's DMP Template Authors <https://github.com/reproducible-reporting/dmp-template/blob/main/AUTHORS.md>
# SPDX-License-Identifier: CC-BY-NC-SA-4.0
set -e

# Settings
# Keep PYTHON_VERSION consistent with requires-python in pyproject.toml.
PYTHON_VERSION=3.15.3
# Keep UV_VERSION consistent with the uv-pre-commit rev in .pre-commit-config.yaml.
UV_VERSION=0.14.0
TYPST_VERSION=0.15.1

# Platform-specific settings
# Update the checksums of all platforms when changing UV_VERSION or TYPST_VERSION.
# Keep the platforms consistent with required-environments in pyproject.toml.
case "$(uname -s)-$(uname -m)" in
  Linux-x86_64)
    # Static builds, which work on any x86_64 Linux system
    TARGET=x86_64-unknown-linux-musl
    UV_SHA256=faea6f7a44be208b108a0356a889cad02491e558920276c8622cf8c9d2caca08
    TYPST_SHA256=a6d077d0a95eed5a2eba715b2dae06be954f624ccbf85758a03f389ded33118c
    SHA256SUM=(sha256sum)
    ;;
  Darwin-arm64)
    TARGET=aarch64-apple-darwin
    UV_SHA256=9f29a3f22aff771cb5695eb5e3f77e359177e6d09ea0278b0aa3928ec6b63fb1
    TYPST_SHA256=48f62ed034aa3a7978309579ac6ca00045e2ef0da73114e8af27cfd8e74dc05a
    SHA256SUM=(shasum -a 256)
    ;;
  *)
    echo "Unsupported platform: $(uname -s) $(uname -m)" >&2
    echo "Only x86_64 Linux and arm64 macOS (Apple Silicon) are supported." >&2
    exit 1
    ;;
esac

# Keep the uv cache and the Python installation inside .venv.
# Absolute paths make this work from any subdirectory.
export UV_CACHE_DIR=$PWD/.venv/cache
export UV_PYTHON_INSTALL_DIR=$PWD/.venv/uv-python

# Install uv
mkdir -p .venv/bin/
UV_NAME=uv-$TARGET
UV_ARCHIVE=.venv/$UV_NAME-$UV_VERSION.tar.gz
curl -LsSf -o $UV_ARCHIVE \
  https://github.com/astral-sh/uv/releases/download/$UV_VERSION/$UV_NAME.tar.gz
echo "$UV_SHA256  $UV_ARCHIVE" | "${SHA256SUM[@]}" --check --quiet
tar -xf $UV_ARCHIVE -C .venv/bin --strip-components=1 $UV_NAME/uv $UV_NAME/uvx
rm $UV_ARCHIVE

# Install venv in the same .venv directory
.venv/bin/uv venv --allow-existing --python=$PYTHON_VERSION --managed-python

# Install the exact package versions from uv.lock
.venv/bin/uv sync --locked

# Install typst (not available on PyPI as a standalone executable)
TYPST_NAME=typst-$TARGET
TYPST_ARCHIVE=.venv/$TYPST_NAME-v$TYPST_VERSION.tar.xz
curl -LsSf -o $TYPST_ARCHIVE \
  https://github.com/typst/typst/releases/download/v$TYPST_VERSION/$TYPST_NAME.tar.xz
echo "$TYPST_SHA256  $TYPST_ARCHIVE" | "${SHA256SUM[@]}" --check --quiet
tar -xf $TYPST_ARCHIVE -C .venv/bin --strip-components=1 $TYPST_NAME/typst
rm $TYPST_ARCHIVE

# Create the shell.sh script
# TYPST_IGNORE_SYSTEM_FONTS makes Typst use only its built-in fonts,
# so the documents do not depend on the fonts installed on the system.
cat > shell.sh << EOF
#!/usr/bin/env bash
export PYTHONNOUSERSITE=1
export PROJECT_ROOT=$PWD
source $PWD/.venv/bin/activate
export TYPST_IGNORE_SYSTEM_FONTS=true
export UV_CACHE_DIR=$UV_CACHE_DIR
export UV_PYTHON_INSTALL_DIR=$UV_PYTHON_INSTALL_DIR
$SHELL -i
EOF
# The .envrc file is shell.sh without the first and the last line.
sed '1d;$d' shell.sh > .envrc
chmod +x shell.sh
