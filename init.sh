#!/bin/bash
set -e

echo "Initializing (install/upgrade) environment for download.sh"
echo "---------------------------------------------------------"

UNAME="$(uname -s)"

command_exists() {
  command -v "$1" >/dev/null 2>&1
}

# Prefer python3 if available
pick_python() {
  if command_exists python3; then
    echo "python3"
  elif command_exists python; then
    echo "python"
  else
    echo ""
  fi
}

install_or_upgrade_pygame() {
  local PY
  PY="$(pick_python)"
  if [[ -z "$PY" ]]; then
    echo "ERROR: Python not found; cannot install pygame."
    exit 1
  fi

  echo "Upgrading pip (user install)..."
  "$PY" -m pip install --user --upgrade pip

  echo "Installing/upgrading pygame..."
  "$PY" -m pip install --user --upgrade pygame
}

# ----------------------------
# macOS (Homebrew)
# ----------------------------
if [[ "$UNAME" == "Darwin" ]]; then
  echo "Detected macOS"

  if ! command_exists brew; then
    echo "Homebrew not found. Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  fi

  echo "Updating Homebrew metadata..."
  brew update

  echo "Installing (if missing) dependencies..."
  brew install yt-dlp ffmpeg python || true

  echo "Upgrading dependencies (if already installed)..."
  brew upgrade yt-dlp ffmpeg python || true

  install_or_upgrade_pygame

# ----------------------------
# Linux (Debian/Ubuntu apt)
# ----------------------------
elif [[ "$UNAME" == "Linux" ]]; then
  echo "Detected Linux"

  if ! command_exists apt; then
    echo "ERROR: This script supports apt-based Linux distros (Ubuntu/Debian)."
    echo "Please install yt-dlp, ffmpeg, python3, and pip manually for your distro."
    exit 1
  fi

  echo "Updating apt package lists..."
  sudo apt update

  echo "Installing dependencies (if missing)..."
  sudo apt install -y yt-dlp ffmpeg python3 python3-pip

  echo "Upgrading installed packages..."
  # Upgrade those packages where possible; don't fail if one name/version differs in a repo
  sudo apt install -y --only-upgrade yt-dlp ffmpeg python3 python3-pip || true

  install_or_upgrade_pygame

# ----------------------------
# Windows (Git Bash / MSYS2 / MINGW)
# ----------------------------
elif [[ "$UNAME" == MINGW* || "$UNAME" == MSYS* || "$UNAME" == CYGWIN* ]]; then
  echo "Detected Windows (Git Bash)"

  if ! command_exists winget; then
    echo "ERROR: winget not found."
    echo "On Windows 10/11, winget is usually available via 'App Installer' (Microsoft Store)."
    echo "Install winget (or App Installer), then rerun init.sh."
    exit 1
  fi

  echo "Upgrading (or installing) yt-dlp..."
  winget upgrade -e --id yt-dlp.yt-dlp || winget install -e --id yt-dlp.yt-dlp

  echo "Upgrading (or installing) ffmpeg..."
  winget upgrade -e --id Gyan.FFmpeg || winget install -e --id Gyan.FFmpeg

  echo "Upgrading (or installing) Python..."
  winget upgrade -e --id Python.Python.3 || winget install -e --id Python.Python.3

  # After installing/upgrading on Windows, PATH might not refresh inside the current Git Bash session.
  # We'll try anyway, but also warn the user if python isn't found.
  if ! command_exists python && ! command_exists python3; then
    echo ""
    echo "NOTE: Python was installed/upgraded, but it isn't available in this Git Bash session yet."
    echo "Close and reopen Git Bash, then rerun:"
    echo "  ./init.sh"
    echo ""
    exit 1
  fi

  install_or_upgrade_pygame

else
  echo "Unsupported system: $UNAME"
  exit 1
fi

# ----------------------------
# Permissions
# ----------------------------
echo ""
echo "Setting executable permissions..."
chmod +x init.sh download.sh || true

echo ""
echo "---------------------------------------------------------"
echo "Setup complete (install/upgrade)."
echo ""
echo "Usage:"
echo "  ./download.sh <link or file>"
