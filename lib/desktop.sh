# Hyprland desktop: dotfiles and the default wallpaper
# (Noctalia does wallpaper, colours, lock screen and idle itself, from config/noctalia/config.toml)

deploy_dotfiles() {
    # config/ mirrors ~/.config: every file in it is copied to the same place there
    info "Copying config files"
    local src
    while IFS= read -r -d '' src; do
        deploy_file "$src" "$HOME/.config/${src#"$REPO_DIR/config/"}"
    done < <(find "$REPO_DIR/config" -type f -print0)

    # the folder Noctalia's wallpaper picker shows, with its first wallpaper (see config/noctalia/config.toml)
    mkdir -p "$HOME/Pictures/wallpapers"
    cp "$REPO_DIR/assets/wallpaper.png" "$HOME/Pictures/wallpapers/"
}

setup_autostart() {
    # No login screen is installed: logging in on the first text console (tty1) starts Hyprland.
    # Other consoles (Ctrl+Alt+F2...) stay plain text logins, to fix things if Hyprland won't start.
    # Start from Arch's default file if there is none, so ~/.bashrc still gets loaded
    [[ -f "$HOME/.bash_profile" ]] || cp /etc/skel/.bash_profile "$HOME/.bash_profile"
    if ! grep -q 'start-hyprland' "$HOME/.bash_profile"; then
        cat << 'EOF' >> "$HOME/.bash_profile"

# arch4wits: start the desktop after logging in on the first console
if [[ -z $WAYLAND_DISPLAY && $(tty) == /dev/tty1 ]]; then
    exec start-hyprland
fi
EOF
    fi
}
