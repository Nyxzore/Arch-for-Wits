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
echo "Installing required packages"
sudo pacman -S --needed "${Packages[@]}"

#Mobile Computing
#android studio 
#see https://developer.android.com/studio/archive for tar.gz redirect for various versions
echo "Installing Android Studio"
download_link="https://redirector.gvt1.com/edgedl/android/studio/ide-zips/2025.3.1.2/android-studio-2025.3.1.2-linux.tar.gz"
curl -Lo /tmp/android-studio.tar.gz $download_link

android_studio_sha256 = "4fe7b7ac431e3e59452b72e13792ec3af7704bd849d195ba29fbbf9c54f5a246"
if sha256sum -c "$android_studio_sha256 /tmp/android-studio.tar.gz"; then
    echo "sha256 match, setting up Android Studio"
    tar -xzf /tmp/android-studio.tar.gz -C /opt
else 
    echo "sha256 mismatch"
fi
rm /tmp/android-studio.tar.gz

#eclipse 
echo "Installing Eclipse"

echo "Welcome to Computer Science!"



