# Pacman packages, read from packages/**/*.txt

install_packages() {
    info "Installing required packages"
    local lists packages
    mapfile -t lists < <(find "$REPO_DIR/packages" -name '*.txt' | sort)
    mapfile -t packages < <(read_packages "${lists[@]}")
    if ! sudo pacman -Syu --needed "${packages[@]}"; then
        error "Package installation failed. Aborting."
        exit 1
    fi
}
