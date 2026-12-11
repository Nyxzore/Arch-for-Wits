# System-wide settings (need sudo)

setup_wireshark() {
    # only root and the wireshark group may capture packets (takes effect after logging in again)
    sudo usermod -aG wireshark "$USER"
}

setup_firefox_policy() {
    # use the Luciole file picker (system-wide policy; "default" so students can still change it)
    # never overwrite a policies.json that already exists (ours from an earlier run, or someone else's)
    if [[ ! -f /etc/firefox/policies/policies.json ]]; then
        sudo install -Dm644 "$REPO_DIR/system/firefox-policies.json" /etc/firefox/policies/policies.json
    fi
}

setup_bluetooth() {
    # Arch installs the Bluetooth service switched off; --now starts it without a reboot
    sudo systemctl enable --now bluetooth
}
