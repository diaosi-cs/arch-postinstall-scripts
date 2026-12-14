# arch-postinstall-scripts

A minimal, zero-bloat post-installation script for Arch Linux to set up my customized Hyprland desktop environment + apps I use from a fresh base install.

> **Note:** This script is tailored to my personal workflow. You might want to review `setup.sh` before running it on your own machine to adjust things as needed (unless you want to completely replicate my setup).

## What It Does

- Installs core Hyprland components and essential CLI/desktop applications.
- Installs and enables the display manager (`sddm`).

## Prerequisites

- A fresh Arch Linux base installation with a working internet connection.
- A non-root user with `sudo` privileges.
- `git` installed (`sudo pacman -S --needed git`).

## Usage

1. Clone this repository:
   ```bash
   git clone https://github.com/diaosi-cs/arch-postinstall-scripts
   cd arch-postinstall-scripts
   ```

2. Make the script executable and run it:
   ```bash
   chmod +x setup.sh
   ./setup.sh
   ```

3. Reboot your system once the script finishes:
   ```bash
   sudo reboot
   ```

## License

[GPL-3.0-or-later](LICENSE)
