# IDEs not packaged for Arch (Mobile Computing), installed into ~/.local/opt

install_android_studio() {
    # see https://developer.android.com/studio/ archive for tar.gz redirects for other versions
    local version="2025.3.1.3"
    local url="https://redirector.gvt1.com/edgedl/android/studio/ide-zips/${version}/android-studio-${version}-linux.tar.gz"
    local sha256="4fe7b7ac431e3e59452b72e13792ec3af7704bd849d195ba29fbbf9c54f5a246"
    local dir="$HOME/.local/opt/android-studio"

    info "Installing Android Studio"
    [[ -d "$dir/bin" ]] && return 0
    install_tarball "Android Studio" "$url" sha256 "$sha256" &&
        write_desktop_entry android-studio "Android Studio" "$dir/bin/studio.sh" "$dir/bin/studio.svg"
}

install_eclipse() {
    local release="2026-09"
    local url="https://download.eclipse.org/technology/epp/downloads/release/${release}/R/eclipse-java-${release}-R-linux-gtk-x86_64.tar.gz"
    local dir="$HOME/.local/opt/eclipse"
    local sha512 icon

    info "Installing Eclipse"
    if [[ ! -x "$dir/eclipse" ]]; then
        # Eclipse publishes the checksum next to the download
        if ! sha512=$(curl --retry 3 --retry-delay 3 -fsSL "${url}.sha512" | awk '{print $1}'); then
            error "Could not download the Eclipse checksum. Run the script again later to retry."
            return 1
        fi
        install_tarball "Eclipse" "$url" sha512 "$sha512" || return 1
    fi

    # app launchers can't show the top-level icon.xpm; the PNG sits in a versioned plugin folder
    icon=$(compgen -G "$dir/plugins/org.eclipse.platform_*/eclipse256.png" | head -1)
    write_desktop_entry eclipse "Eclipse IDE" "$dir/eclipse" "${icon:-$dir/icon.xpm}"
}
