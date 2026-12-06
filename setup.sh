#!/bin/bash
set -eu

if [ "$EUID" -eq 0 ]; then
	echo "Don't run this script with sudo! Run it as your normal user."
	exit 1
fi

sudo sed -i 's/^#\?ParallelDownloads = .*/ParallelDownloads = 10/' /etc/pacman.conf
sudo pacman -Syu --noconfirm

sudo pacman -S --needed --noconfirm \
	dunst grim hyprland kitty qt5-wayland qt6-wayland slurp xdg-desktop-portal-hyprland \
	intel-media-driver vpl-gpu-rt vulkan-intel sddm nano htop nautilus hyprpolkitagent hyprlauncher \
	waybar otf-font-awesome hyprpaper hyprlock hypridle hyprsunset brightnessctl udiskie \
	network-manager-applet blueman bluez-obex power-profiles-daemon thermald \
	fcitx5-configtool fcitx5-chinese-addons hplip nwg-look gnome-themes-extra \
	gnome-text-editor papers loupe mpv gnome-calculator gnome-boxes \
	github-cli fastfetch nano htop

sudo systemctl enable sddm power-profiles-daemon thermald

if ! command -v paru &> /dev/null; then
	sudo pacman -S --needed --noconfirm base-devel git
	cd "$HOME"
	git clone https://aur.archlinux.org/paru.git
	cd "$HOME/paru"
	makepkg -sir --noconfirm
	cd "$HOME" && rm -rf "$HOME/paru"
fi

paru -S --needed --noconfirm \
	google-chrome visual-studio-code-bin rustdesk-bin elecwhat-bin

echo "Setup is complete, please reboot your system."
