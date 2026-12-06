#!/usr/bin/env bash
# ==============================================================================
# Bootstrap essential Platform Engineering CLI tools on WSL2 Ubuntu
# ==============================================================================
set -euo pipefail

echo "==> Provisioning baseline CLI tools..."

APT_PACKAGES=()
for pkg in curl gh shellcheck jq; do
    if ! command -v "${pkg}" >/dev/null 2>&1; then
        APT_PACKAGES+=("${pkg}")
    fi
done

if [ "${#APT_PACKAGES[@]}" -gt 0 ]; then
    sudo apt-get update
    sudo apt-get install -y "${APT_PACKAGES[@]}"
fi

if ! command -v uv >/dev/null 2>&1; then
    curl -LsSf https://astral.sh/uv/install.sh | sh
fi

echo "==> Tool provisioning complete."
