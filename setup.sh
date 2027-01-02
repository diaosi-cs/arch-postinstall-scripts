#!/bin/bash
set -euo pipefail

if [ "$EUID" -eq 0 ]; then echo "Don't run as root" && exit 1; fi

sudo sed -i 's/^#\?ParallelDownloads = .*/ParallelDownloads = 10/' /etc/pacman.conf

sudo pacman -Syu --needed --noconfirm \
	dunst grim htop hyprland kitty nano slurp xdg-desktop-portal-hyprland \
	intel-media-driver vpl-gpu-rt vulkan-intel ly thunar hyprpolkitagent hyprlauncher \
	waybar otf-font-awesome hyprpaper hyprlock hypridle hyprsunset brightnessctl udiskie \
	network-manager-applet blueman bluez-obex gvfs power-profiles-daemon thermald \
	nwg-look adw-gtk-theme hplip fcitx5-configtool fcitx5-chinese-addons \
	bluefish zathura-pdf-poppler qalculate-gtk loupe virt-manager \
	qemu-desktop dnsmasq mpv github-cli fastfetch

sudo systemctl enable --now power-profiles-daemon thermald libvirtd.socket
sudo systemctl enable ly@tty2 && sudo systemctl disable getty@tty2
sudo usermod -aG libvirt "$USER" && sudo virsh net-autostart default

if ! command -v paru &> /dev/null; then
	sudo pacman -S --needed --noconfirm base-devel git
	cd "/tmp" && sudo rm -rf "/tmp/paru-bin/"
	git clone https://aur.archlinux.org/paru-bin.git
	cd "/tmp/paru-bin" && makepkg -sir --noconfirm
	cd "/tmp" && rm -rf "/tmp/paru-bin"
fi

paru -S --needed --noconfirm google-chrome vscodium-bin rustdesk-bin elecwhat-bin
echo "Done. Please reboot."
