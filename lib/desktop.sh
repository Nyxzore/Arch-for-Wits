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
