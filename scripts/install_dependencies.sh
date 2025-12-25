#!/usr/bin/env bash
set -euo pipefail

# NightWatcher dependency installer (Ubuntu/Debian)
# Installs build tools + required libraries for:
#   - nightwatcher: rrdtool, pthreads, cjson, curl
#   - nwconsole: ncurses

if [[ ${EUID:-$(id -u)} -ne 0 ]]; then
  echo "This script must be run as root (use: sudo $0)" >&2
  exit 1
fi

if ! command -v apt-get >/dev/null 2>&1; then
  echo "apt-get not found. This script currently supports Ubuntu/Debian." >&2
  exit 1
fi

export DEBIAN_FRONTEND=noninteractive

apt-get update

# Toolchain / build tools
apt-get install -y --no-install-recommends \
  build-essential \
  cmake \
  pkg-config

# NightWatcher libraries
apt-get install -y --no-install-recommends \
  librrd-dev \
  libcurl4-openssl-dev \
  libcjson-dev

# nwconsole libraries
apt-get install -y --no-install-recommends \
  libncurses-dev

echo "NightWatcher dependencies installed successfully."