#!/usr/bin/env bash
set -e

# --- Checking functions ---
command_exists() { command -v "$1" >/dev/null 2>&1; }

check_python() {
    if command_exists python3; then
        PY_VER=$(python3 -c 'import sys; print(".".join(map(str, sys.version_info[:2])))')
        if (( $(echo "$PY_VER >= 3.9" | bc -l) )); then
            return 0
        fi
    fi
    return 1
}

check_package() {
    python3 -c "import $1" >/dev/null 2>&1
}

# --- Docker ---
if ! command_exists docker; then
    sudo apt-get update
    sudo apt-get install -y docker.io
fi

# --- Docker Compose ---
if ! command_exists docker-compose; then
    sudo apt-get install -y docker-compose
fi

# --- Python ---
if ! check_python; then
    sudo apt-get install -y python3.11 python3.11-venv python3.11-dev
fi

# --- pip ---
if ! command_exists pip3; then
    sudo apt-get install -y python3-pip
fi

# --- Python packages ---
PACKAGES=("django" "torch" "torchvision" "Pillow")
for pkg in "${PACKAGES[@]}"; do
    if ! check_package $pkg; then
        pip3 install --upgrade $pkg
    fi
done