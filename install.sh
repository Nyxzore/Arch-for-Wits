#!/bin/bash
#install script for students setting up arch for wits

trap 'rm -f android-studio.tar.gz eclipse.tar.gz' EXIT

if [[ $EUID -eq 0 ]]; then
   echo "This script must not be run as root" 
   exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)" 
cd "$SCRIPT_DIR" || { echo -e "\e[31mCould not change to script directory\e[0m"; exit 1; }
LOG_FILE="$HOME/wits-install.txt"
exec > >(tee "$LOG_FILE") 2>&1

Packages=(
    #System packages
    sof-firmware

    hyprland
    hyprpicker
    hyprshot
    hyprpm
    hyprlock
    hypridle
    hyprpolkitagent #passwds

    kitty
    wofi
    base-devel
    curl
    openssh
    unzip
    meson
    luciole #file manager
    xdg-desktop-portal-gtk
    xdg-desktop-portal-hyprland #screen sharing
    cpio
    pkgconf
    quickshell
    brightnessctl

    noto-fonts 
    noto-fonts-emoji 
    fastfetch
    imagemagick
    matugen
    firefox

    pipewire 
    pipewire-jack
    wireplumber 
    pipewire-pulse 
    pipewire-alsa

    #-------------------------First Year------------------------------
    #Introduction to algorithms and programming
    code 
    nano 
    vim

    python 
    python-pip
    gcc
    gdb

    #Basic computer orginastion

    #Introduction to data structures and algorithms 
    qtcreator 
    qt6-multimedia-ffmpeg
    make 
    cmake

    #Discrete computational structures

    #-------------------------Second Year------------------------------
    #Database Fundamentals
    postgresql

    #Mobile Computing
    jdk-openjdk
    #eclipise and android studio 

    #Computer Networks
    bind
    tcpdump
    net-tools
    wireshark-qt

    #Analysis of Algorithms
    

    #-------------------------Applied Mathematics------------------------------
    #Scientific Computing(I|II)
    jupyter-notebook 

    #Mathematical Methods and Modelling(I|II)

    #Mechanics(I|II)

    #-------------------------Mathematics------------------------------
    #Introduction to Statistics
    r
) 
echo -e "\e[32mInstalling required packages\e[0m"
if ! sudo pacman -Syu --needed "${Packages[@]}"; then
    echo -e "\e[31mPackage installation failed. Aborting.\e[0m"
    exit 1
fi

#wireshark: only root and the wireshark group may capture packets (takes effect after logging in again)
sudo usermod -aG wireshark "$USER"

#firefox: use the Luciole file picker (system-wide policy; "default" so students can still change it)
#never overwrite a policies.json someone already made
if [[ ! -f /etc/firefox/policies/policies.json ]]; then
    sudo mkdir -p /etc/firefox/policies
    sudo tee /etc/firefox/policies/policies.json > /dev/null << 'EOF'
{
  "policies": {
    "Preferences": {
      "widget.use-xdg-desktop-portal.file-picker": {
        "Value": 1,
        "Status": "default",
        "Type": "number"
      }
    }
  }
}
EOF
else
    echo -e "\e[33m/etc/firefox/policies/policies.json already exists, not changing it\e[0m"
fi


#plugins
mkdir -p "$HOME/.local/bin"

cat << 'EOF' > "$HOME/.local/bin/a4w-first-login"
#!/bin/bash
echo -e "\e[32mSetting up Hyprland plugins (first login and after Hyprland updates)\e[0m"
if hyprpm update &&
   { hyprpm list | grep -q hyprexpo || hyprpm add https://github.com/sandwichfarm/hyprexpo; } &&
   hyprpm enable hyprexpo &&
   hyprpm reload -n; then
    echo -e "\e[32mDone! ALT+Tab now opens the workspace overview.\e[0m"
else
    echo -e "\e[31mPlugin setup failed. It will try again on your next login.\e[0m"
fi
read -rp "Press Enter to close"
EOF
chmod +x "$HOME/.local/bin/a4w-first-login"

#wallpaper picker https://github.com/dhrruvsharma/qs-wallpaperpicker.git
mkdir -p $HOME/Pictures/wallpapers
cp "wallpaper.png" "$HOME/Pictures/wallpapers"

#pinned to a tested commit: its install.sh runs sudo, so never run whatever is newest
#to update: test a newer commit yourself, then change this hash
qs_wallpaperpicker_commit="3cfae3517cc683133508d1a035eb8f3eb775126d"
echo -e "\e[32mInstalling qs-wallpaperpicker\e[0m"
if [[ ! -d "$HOME/.config/qs-wallpaperpicker" ]]; then
    git clone https://github.com/dhrruvsharma/qs-wallpaperpicker.git "$HOME/.config/qs-wallpaperpicker"
else
    git -C "$HOME/.config/qs-wallpaperpicker" fetch --quiet origin
fi
if git -C "$HOME/.config/qs-wallpaperpicker" checkout --quiet "$qs_wallpaperpicker_commit"; then
    bash "$HOME/.config/qs-wallpaperpicker/install.sh"
else
    echo -e "\e[31mCould not check out the tested qs-wallpaperpicker version, skipping its install\e[0m"
fi

# Ensure ~/.local/bin is in PATH on fresh Arch installs so Hyprland finds qs-wallpaperpicker
if ! grep -q '\.local/bin' "$HOME/.bashrc" 2>/dev/null; then
    echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.bashrc"
fi

# file picker (Luciole)
mkdir -p "$HOME/.config/xdg-desktop-portal"
cat << 'EOF' > "$HOME/.config/xdg-desktop-portal/hyprland-portals.conf"
[preferred]
default=hyprland;gtk
org.freedesktop.impl.portal.FileChooser=luciole;gtk
EOF

##fastfetch
echo -e "\e[32mfastfetch setup\e[0m"

mkdir -p "$HOME/.config/fastfetch" "$HOME/.config/hypr"
#fastfetch only reads config.jsonc, so copy it under that name
cp -f fastfetch.jsonc "$HOME/.config/fastfetch/config.jsonc"
cp -f fastfetch_image.png "$HOME/.config/fastfetch/"
cp -f hyprland.lua "$HOME/.config/hypr/"

##matugen (colours from the wallpaper for Hyprland, kitty and fastfetch)
echo -e "\e[32mmatugen setup\e[0m"
mkdir -p "$HOME/.config/matugen" "$HOME/.cache/matugen"
cp -r matugen/. "$HOME/.config/matugen/"

#kitty loads the colours matugen writes (fastfetch uses them)
mkdir -p "$HOME/.config/kitty"
if ! grep -qs 'matugen/kitty-colors.conf' "$HOME/.config/kitty/kitty.conf"; then
    echo 'include ~/.cache/matugen/kitty-colors.conf' >> "$HOME/.config/kitty/kitty.conf"
fi

#generate the colours once now, so the first login already matches the default wallpaper
#--prefer picks a colour without asking (matugen otherwise prompts)
if ! matugen image --prefer saturation "$HOME/Pictures/wallpapers/wallpaper.png"; then
    echo -e "\e[31mCould not generate colours from the wallpaper (the default green will be used)\e[0m"
fi

echo -e "\e[32mSetting up pgsql\e[0m"
#pgsql https://wiki.archlinux.org/title/PostgreSQL
if sudo test ! -f /var/lib/postgres/data/PG_VERSION; then
    sudo -iu postgres initdb --locale=C.UTF-8 -E UTF8 -D /var/lib/postgres/data --data-checksums --auth-local=peer --auth-host=scram-sha-256
fi
sudo systemctl enable --now postgresql
sudo -iu postgres createuser -s "$USER" 2>/dev/null || true
sudo -iu postgres createdb -O "$USER" "$USER" 2>/dev/null || true

#Mobile Computing
#android studio 
#see https://developer.android.com/studio/  archive for tar.gz redirect for various versions
echo -e "\e[32mInstalling Android Studio\e[0m"
if [[ ! -d $HOME/.local/opt/android-studio/bin ]]; then
download_link="https://redirector.gvt1.com/edgedl/android/studio/ide-zips/2025.3.1.3/android-studio-2025.3.1.3-linux.tar.gz"
curl --retry 3 --retry-delay 3 -fLo android-studio.tar.gz "$download_link"

android_studio_sha256="4fe7b7ac431e3e59452b72e13792ec3af7704bd849d195ba29fbbf9c54f5a246"
if echo "$android_studio_sha256  android-studio.tar.gz" | sha256sum -c -; then
    echo "sha256 match, setting up Android Studio"
    mkdir -p ~/.local/opt
    tar -xzf android-studio.tar.gz -C ~/.local/opt
    mkdir -p ~/.local/share/applications
    cat << EOF > $HOME/.local/share/applications/android-studio.desktop
[Desktop Entry]
Type=Application
Name=Android Studio
Exec=$HOME/.local/opt/android-studio/bin/studio.sh
Icon=$HOME/.local/opt/android-studio/bin/studio.svg
Terminal=false
Categories=Development;IDE;
EOF
else 
    echo -e "\e[31mandroid-studio sha256 mismatch\e[0m"
fi
rm -f android-studio.tar.gz
fi

#eclipse
echo -e "\e[32mInstalling Eclipse\e[0m"
if [[ ! -x "$HOME/.local/opt/eclipse/eclipse" ]]; then
eclipse_release="2026-09"
eclipse_file="eclipse-java-${eclipse_release}-R-linux-gtk-x86_64.tar.gz"
eclipse_url="https://download.eclipse.org/technology/epp/downloads/release/${eclipse_release}/R/${eclipse_file}"

if curl --retry 3 --retry-delay 3 -fLo eclipse.tar.gz "$eclipse_url" && \
   eclipse_sha512=$(curl --retry 3 --retry-delay 3 -fsSL "${eclipse_url}.sha512" | awk '{print $1}') && \
   [[ -n "$eclipse_sha512" ]] && \
   echo "$eclipse_sha512  eclipse.tar.gz" | sha512sum -c -; then
    echo "sha512 match, setting up Eclipse"
    mkdir -p ~/.local/opt
    tar -xzf eclipse.tar.gz -C ~/.local/opt
    mkdir -p ~/.local/share/applications
    cat << EOF > $HOME/.local/share/applications/eclipse.desktop
[Desktop Entry]
Type=Application
Name=Eclipse IDE
Exec=$HOME/.local/opt/eclipse/eclipse
Icon=$HOME/.local/opt/eclipse/icon.xpm
Terminal=false
Categories=Development;IDE;
EOF
else
    echo -e "\e[31mEclipse download or sha512 mismatch\e[0m"
fi
rm -f eclipse.tar.gz
fi


echo -e "\e[32mWelcome to Computer Science!\e[0m"
echo -e "\e[32mIf you encountered errors(red messages) while running the script feel free to contact 2950668@students.wits.ac.za\e[0m"