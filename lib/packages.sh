# Pacman packages, read from packages/**/*.txt

install_packages() {
    info "Installing required packages"
    local lists packages
    mapfile -t lists < <(find "$REPO_DIR/packages" -name '*.txt' | sort)
    mapfile -t packages < <(read_packages "${lists[@]}")
    if ! sudo pacman -Syu --needed "${packages[@]}"; then
        # usually a mirror mid-update ("404" errors above): a fresh package list fixes it
        error "Package installation failed. Aborting."
        error "If you see \"404\" errors above, run: sudo pacman -Syy   then run this script again."
        exit 1
    fi
}
