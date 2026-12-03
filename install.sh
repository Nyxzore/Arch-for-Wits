#!/bin/bash
#install script for students setting up arch for wits

$Packages =(
    hyprland
    kitty
    wofi

    noto-fonts 
    noto-fonts-emoji 
    fastfetch

    pipewire 
    pipewire-jack 

    qtcreator 
    code 
    nano 
    vim 
    jupyter-notebook 

    python 
    gcc 

    bind
) 

sudo pacman -S "$Packages[@]"