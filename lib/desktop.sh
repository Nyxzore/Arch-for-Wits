# Hyprland desktop: scripts, dotfiles, wallpaper picker and wallpaper colours

setup_local_bin() {
    mkdir -p "$HOME/.local/bin"
    # Ensure ~/.local/bin is in PATH: in .bashrc for future shells, and right now for the rest of
    # this script, so the wallpaper picker's installer puts its command there instead of asking
    # for sudo to use /usr/local/bin
    if ! grep -q '\.local/bin' "$HOME/.bashrc" 2>/dev/null; then
        # shellcheck disable=SC2016 # expand when .bashrc runs, not now
        echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.bashrc"
    fi
    [[ ":$PATH:" == *":$HOME/.local/bin:"* ]] || export PATH="$HOME/.local/bin:$PATH"

    install -m755 "$REPO_DIR"/bin/* "$HOME/.local/bin/"
}

install_wallpaper_picker() {
    # https://github.com/dhrruvsharma/qs-wallpaperpicker
    # pinned to a tested commit: its install.sh runs sudo, so never run whatever is newest
    # to update: test a newer commit yourself, then change this hash
    local commit="3cfae3517cc683133508d1a035eb8f3eb775126d"
    local dir="$HOME/.config/qs-wallpaperpicker"

    mkdir -p "$HOME/Pictures/wallpapers"
    cp "$REPO_DIR/assets/wallpaper.png" "$HOME/Pictures/wallpapers/"

    info "Installing qs-wallpaperpicker"
    if [[ ! -d "$dir" ]]; then
        git clone https://github.com/dhrruvsharma/qs-wallpaperpicker.git "$dir"
    else
        git -C "$dir" fetch --quiet origin
    fi
    if git -C "$dir" checkout --quiet "$commit"; then
        bash "$dir/install.sh"
    else
        error "Could not check out the tested qs-wallpaperpicker version, skipping its install"
    fi
}

deploy_dotfiles() {
    # config/ mirrors ~/.config: every file in it is copied to the same place there
    info "Copying config files"
    local src
    while IFS= read -r -d '' src; do
        deploy_file "$src" "$HOME/.config/${src#"$REPO_DIR/config/"}"
    done < <(find "$REPO_DIR/config" -type f -print0)

    # lock screen + idle: start from Hyprland's example configs, never overwriting the student's own
    # (hypridle dims, locks after 5 min, turns the screen off and suspends after 30 min; hyprlock is the lock screen)
    cp --update=none /usr/share/hypr/hypridle.conf /usr/share/hypr/hyprlock.conf "$HOME/.config/hypr/"
}

setup_colours() {
    # matugen: colours from the wallpaper for Hyprland, kitty and fastfetch
    info "matugen setup"
    mkdir -p "$HOME/.cache/matugen"

    # kitty loads the colours matugen writes (fastfetch uses them)
    mkdir -p "$HOME/.config/kitty"
    if ! grep -qs 'matugen/kitty-colors.conf' "$HOME/.config/kitty/kitty.conf"; then
        echo 'include ~/.cache/matugen/kitty-colors.conf' >> "$HOME/.config/kitty/kitty.conf"
    fi

    # generate the colours once now, so the first login already matches the default wallpaper
    # --prefer picks a colour without asking (matugen otherwise prompts)
    if ! matugen image --prefer saturation "$HOME/Pictures/wallpapers/wallpaper.png"; then
        error "Could not generate colours from the wallpaper (the default green will be used)"
    fi
}
