#!/bin/bash

clear
echo "======================================"
echo "   WolfgangOS Parallax-3 Installer    "
echo "======================================"

read -p "Enter product key (or press Enter to skip): " key

if [ "$key" != "WGX9-PLX3-A7K2" ]; then
    echo "Invalid or no key. Exiting..."
    exit 0
fi

echo "Valid key! Installing WolfgangOS..."

# Update system
sudo apt update && sudo apt upgrade -y

# Install core tools
sudo apt install -y gnome-tweaks gnome-shell-extensions neofetch curl git

# Install Extension Manager
sudo apt install -y gnome-shell-extension-manager

# Branding: hostname
sudo hostnamectl set-hostname wolfgang-os

# Fix hosts file
sudo sed -i 's/127.0.1.1.*/127.0.1.1    wolfgang-os/g' /etc/hosts

# Rebrand OS
sudo sed -i 's/^NAME=.*/NAME="WolfgangOS"/' /etc/os-release
sudo sed -i 's/^PRETTY_NAME=.*/PRETTY_NAME="WolfgangOS Parallax-3"/' /etc/os-release

# GRUB branding
sudo sed -i 's/^GRUB_DISTRIBUTOR=.*/GRUB_DISTRIBUTOR="WolfgangOS"/' /etc/default/grub
sudo update-grub

# Remove Ubuntu branding
sudo apt remove -y ubuntu-logo ubuntu-wallpapers || true

# Set dark theme
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'

# Install fonts + icons
sudo apt install -y fonts-inter papirus-icon-theme

# Set icon theme
gsettings set org.gnome.desktop.interface icon-theme 'Papirus'

# Neofetch config
mkdir -p ~/.config/neofetch
echo 'ascii_distro="WolfgangOS"' > ~/.config/neofetch/config.conf

# Done
echo "======================================"
echo " WolfgangOS Installed Successfully!   "
echo " Restart your system to apply all     "
echo " changes and install extensions via   "
echo " Extension Manager                    "
echo "======================================"

