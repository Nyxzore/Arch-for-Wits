#!/bin/bash
#install script for students setting up arch for wits

Packages=(
    #System packages
    hyprland
    kitty
    wofi

    noto-fonts 
    noto-fonts-emoji 
    fastfetch

    pipewire 
    pipewire-jack 

    #-------------------------First Year------------------------------
    #Introduction to algorithms and programming
    code 
    nano 
    vim

    python 
    gcc

    #Basic computer orginastion

    #Introduction to data structures and algorithms 
    qtcreator 
    make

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

    #Analysis of Algorithms


    #-------------------------Applied Mathematics------------------------------
    #Scientific Computing(I|II)
    jupyter-notebook 

    #Mathematical Methods and Modelling(I|II)

    #Mechanics(I|II)
) 
echo -e "\e[32mInstalling required packages\e[0m"
sudo pacman -S --needed "${Packages[@]}"

#Mobile Computing
#android studio 
#see https://developer.android.com/studio/  archive for tar.gz redirect for various versions
echo -e "\e[32mInstalling Android Studio\e[0m"
download_link="https://redirector.gvt1.com/edgedl/android/studio/ide-zips/2025.3.1.2/android-studio-2025.3.1.2-linux.tar.gz"
curl -Lo /tmp/android-studio.tar.gz "$download_link"

android_studio_sha256="4fe7b7ac431e3e59452b72e13792ec3af7704bd849d195ba29fbbf9c54f5a246"
if echo "$android_studio_sha256  /tmp/android-studio.tar.gz" | sha256sum -c -; then
    echo "sha256 match, setting up Android Studio"
    sudo tar -xzf /tmp/android-studio.tar.gz -C /opt
    mkdir -p ~/.local/share/applications
    cat << 'EOF' > ~/.local/share/applications/android-studio.desktop
[Desktop Entry]
Type=Application
Name=Android Studio
Exec=/opt/android-studio/bin/studio.sh
Icon=/opt/android-studio/bin/studio.svg
Terminal=false
Categories=Development;IDE;
EOF
else 
    echo -e "\e[31mandroid-studio sha256 mismatch\e[0m"
fi
rm -f /tmp/android-studio.tar.gz

#eclipse 
echo -e "\e[32mInstalling Eclipse\e[0m"
eclipse_release="2026-09"
eclipse_file="eclipse-java-${eclipse_release}-R-linux-gtk-x86_64.tar.gz"
eclipse_path="/technology/epp/downloads/release/${eclipse_release}/R/${eclipse_file}"

curl -fLo /tmp/eclipse.tar.gz "https://www.eclipse.org/downloads/download.php?file=${eclipse_path}&r=1"
eclipse_sha512=$(curl -fsSL "https://www.eclipse.org/downloads/sums.php?file=${eclipse_path}&type=sha512" | awk '{print $1}')

if echo "$eclipse_sha512  /tmp/eclipse.tar.gz" | sha512sum -c -; then
    echo "sha512 match, setting up Eclipse"
    sudo rm -rf /opt/eclipse
    sudo tar -xzf /tmp/eclipse.tar.gz -C /opt
    mkdir -p ~/.local/share/applications
    cat << 'EOF' > ~/.local/share/applications/eclipse.desktop
[Desktop Entry]
Type=Application
Name=Eclipse IDE
Exec=/opt/eclipse/eclipse
Icon=/opt/eclipse/icon.xpm
Terminal=false
Categories=Development;IDE;
EOF
else
    echo -e "\e[31msha512 mismatch\e[0m"
fi
rm -f /tmp/eclipse.tar.gz


echo -e "\e[32mWelcome to Computer Science!\e[0m"
echo -e "\e[32mIf you encountered errors(red messages) while running the script feel free to contact 2950668@students.wits.ac.za\e[0m"
