# Hyprland desktop: dotfiles and the wallpapers
# Wallpaper, colours, lock screen and idle: config/noctalia/config.toml

deploy_dotfiles() {
    # config/ mirrors ~/.config: every file in it is copied to the same place there
    info "Copying config files"
    local src
    while IFS= read -r -d '' src; do
        deploy_file "$src" "$HOME/.config/${src#"$REPO_DIR/config/"}"
    done < <(find "$REPO_DIR/config" -type f -print0)

    # the folder Noctalia's wallpaper picker (ALT+W) shows (see config/noctalia/config.toml)
    mkdir -p "$HOME/Pictures/wallpapers"
    cp "$REPO_DIR"/assets/wallpapers/*.jpg "$HOME/Pictures/wallpapers/"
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

install_about() {
    # "About Arch for Wits" in the app launcher: the disclaimer and credits, opened in a terminal
    install -Dm644 "$REPO_DIR/CREDITS.md" "$HOME/.local/share/arch4wits/CREDITS.md"
    write_desktop_entry arch4wits-about "About Arch for Wits" \
        "kitty --title \"About Arch for Wits\" less $HOME/.local/share/arch4wits/CREDITS.md" \
        help-about "Utility;"
}

setup_shell() {
    # prompt and fastfetch live in ~/.config/arch4wits/bashrc (copied by deploy_dotfiles)
    if ! grep -q 'arch4wits/bashrc' "$HOME/.bashrc" 2>/dev/null; then
        printf '\n# Arch for Wits: prompt and fastfetch\n[[ -f ~/.config/arch4wits/bashrc ]] && . ~/.config/arch4wits/bashrc\n' >> "$HOME/.bashrc"
    fi
}
