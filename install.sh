#!/bin/bash
# install script for students setting up arch for wits
# The steps live in lib/; this file only runs them in order.

if [[ $EUID -eq 0 ]]; then
    echo "This script must not be run as root"
    exit 1
fi

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# Downloads and unpacking happen here, next to where the IDEs end up: not /tmp, which on Arch
# lives in RAM and is too small for Android Studio. Same disk also makes the final mv instant.
mkdir -p "$HOME/.local/opt"
A4W_TMP="$(mktemp -d -p "$HOME/.local/opt" .a4w-tmp.XXXXXX)"
trap 'rm -rf "$A4W_TMP"' EXIT

# append, so a re-run keeps the error from the run before it
LOG_FILE="$HOME/wits-install.txt"
exec > >(tee -a "$LOG_FILE") 2>&1
echo "===== arch4wits install, $(date) ====="

for lib in "$REPO_DIR"/lib/*.sh; do
    # shellcheck source=/dev/null
    source "$lib"
done

install_packages          # lib/packages.sh (exits if pacman fails)
setup_wireshark           # lib/system.sh
setup_firefox_policy
setup_bluetooth

deploy_dotfiles           # lib/desktop.sh
setup_autostart
setup_shell
install_about

setup_postgres            # lib/postgres.sh

install_android_studio    # lib/ides.sh
install_eclipse

info "Welcome to Computer Science!"
