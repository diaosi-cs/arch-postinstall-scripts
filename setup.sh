#!/bin/bash
set -eu

if [ "$EUID" -eq 0 ]; then
	echo "Setup cannot continue with elevated privileges." && exit 1
fi

echo "Welcome to Setup."

sudo sed -i 's/^#\?ParallelDownloads = .*/ParallelDownloads = 10/' /etc/pacman.conf

sudo pacman -Syu --needed --noconfirm \
	dunst grim hyprland kitty slurp xdg-desktop-portal-hyprland \
	nano htop intel-media-driver vpl-gpu-rt vulkan-intel sddm \
	nautilus hyprpolkitagent hyprlauncher waybar otf-font-awesome \
	hyprpaper hyprlock hypridle hyprsunset brightnessctl udiskie \
	network-manager-applet blueman bluez-obex power-profiles-daemon thermald \
	nwg-look gnome-themes-extra hplip fcitx5-configtool fcitx5-chinese-addons \
	gnome-text-editor papers loupe gnome-calculator virt-manager \
	qemu-desktop edk2-ovmf dnsmasq mpv github-cli fastfetch

sudo systemctl enable power-profiles-daemon thermald libvirtd.socket sddm
sudo virsh net-autostart default && sudo usermod -aG libvirt "$USER"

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

echo "Setup has finished configuring your computer. You must restart your computer to apply these changes."
