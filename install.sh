#!/usr/bin/env bash
# GLC Installer

set -Eeuo pipefail

REPO="https://github.com/iz4c810/glc.git"
INSTALL_DIR="$HOME/.local/bin"
INSTALL_PATH="$INSTALL_DIR/glc"

echo "================================"
echo "       GLC INSTALLER"
echo "================================"

echo ":: ==> Checking dependencies"

if ! command -v git >/dev/null 2>&1; then
    echo "ERROR: Git is required to install GLC."
    exit 1
fi

echo ":: ==> Optional backends:"
echo "GCC, Clang, Rustc, Cargo, Ruby, FASM, Dotnet-SDK, NodeJS, NPM, Python"

echo ":: ==> These dependencies must be installed separately."

echo ":: ==> Creating installation directory"
mkdir -p "$INSTALL_DIR"

TMP_DIR=$(mktemp -d)
trap 'rm -rf "$TMP_DIR"' EXIT

echo ":: ==> Cloning GLC repository"
git clone --depth 1 "$REPO" "$TMP_DIR/glc"

echo ":: ==> Installing GLC"
if [[ ! -f "$TMP_DIR/glc/glc" ]]; then
    echo "ERROR: GLC executable not found in repository."
    exit 1
fi

install -m 755 "$TMP_DIR/glc/glc" "$INSTALL_PATH"

echo ":: ==> Installation complete!"
echo "GLC installed at: $INSTALL_PATH"

if [[ ":$PATH:" != *":$INSTALL_DIR:"* ]]; then
    echo
    echo "WARNING: ~/.local/bin is not in your PATH."
    echo 'Add this to your shell configuration:'
    echo 'export PATH="$HOME/.local/bin:$PATH"'
fi

echo
echo "Try running: glc --version"