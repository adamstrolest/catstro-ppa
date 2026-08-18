#!/bin/bash
# CATstro apt repository setup script
set -e

REPO_URL="https://adamstrolest.github.io/catstro-ppa"
KEY_URL="${REPO_URL}/catstro-ppa.gpg.key"

if [ "$(id -u)" -ne 0 ]; then
    echo "Please run as root (sudo)."
    exit 1
fi

echo "Adding CATstro GPG key..."
curl -fsSL "${KEY_URL}" | gpg --dearmor -o /usr/share/keyrings/catstro-ppa.gpg

echo "Adding CATstro apt source..."
echo "deb [signed-by=/usr/share/keyrings/catstro-ppa.gpg] ${REPO_URL} stable main" \
    > /etc/apt/sources.list.d/catstro-ppa.list

echo "Updating apt..."
apt-get update

echo
echo "CATstro PPA installed."
echo "Available packages:"
apt-cache search catstro
echo
echo "Install the full kit with:  apt install catstro-full-kit"