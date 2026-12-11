# Pacman packages, read from packages/**/*.txt

# pacman takes its package list from the first mirror. A third-party mirror stuck mid-update
# serves a stale list and the whole install fails with "404" errors, so put Arch's own mirror
# (routes to the nearest official one) first. The student's mirrors stay below as fallbacks.
use_official_mirror() {
    local mirrorlist=/etc/pacman.d/mirrorlist
    if ! grep -q '^Server = https://geo.mirror.pkgbuild.com/' "$mirrorlist"; then
        sudo cp "$mirrorlist" "$mirrorlist.a4w.bak"
        # shellcheck disable=SC2016 # $repo and $arch are filled in by pacman, not the shell
        sudo sed -i '1i Server = https://geo.mirror.pkgbuild.com/$repo/os/$arch' "$mirrorlist"
    fi
}

install_packages() {
    info "Installing required packages"
    use_official_mirror
    local lists packages
    mapfile -t lists < <(find "$REPO_DIR/packages" -name '*.txt' | sort)
    mapfile -t packages < <(read_packages "${lists[@]}")
    # -yy: always fetch a fresh package list, from the mirror now listed first
    if ! sudo pacman -Syyu --needed "${packages[@]}"; then
        error "Package installation failed. Aborting."
        error "If you see \"404\" errors above, a mirror is mid-update: run this script again in an hour."
        exit 1
    fi
}
