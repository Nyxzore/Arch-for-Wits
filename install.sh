#!/bin/bash
# install script for students setting up arch for wits
# The steps live in lib/; this file only runs them in order.

if [[ $EUID -eq 0 ]]; then
    echo "This script must not be run as root"
    exit 1
fi

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
A4W_TMP="$(mktemp -d)"
trap 'rm -rf "$A4W_TMP"' EXIT

LOG_FILE="$HOME/wits-install.txt"
exec > >(tee "$LOG_FILE") 2>&1

for lib in "$REPO_DIR"/lib/*.sh; do
    # shellcheck source=/dev/null
    source "$lib"
done

install_packages          # lib/packages.sh (exits if pacman fails)
setup_wireshark           # lib/system.sh
setup_firefox_policy

setup_local_bin           # lib/desktop.sh
install_wallpaper_picker
deploy_dotfiles
setup_colours

setup_postgres            # lib/postgres.sh

install_android_studio    # lib/ides.sh
install_eclipse

info "Welcome to Computer Science!"
