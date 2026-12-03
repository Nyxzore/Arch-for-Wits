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
curl -Lo android-studio.tar.gz https://redirector.gvt1.com/edgedl/android/studio/ide-zips/2025.3.1.2/android-studio-2025.3.1.2-linux.tar.gz
#tar -xzf android-studio.tar.gz
#cd android-studio
#bash install.sh
#cd ..

