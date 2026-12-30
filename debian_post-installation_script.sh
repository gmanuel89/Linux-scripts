#!/usr/bin/env bash
set -Eeuo pipefail
#### DEBIAN (GNOME)
## Upgrade and cleanup
sudo apt update && sudo apt upgrade -y
## Enable SSH access
sudo apt install -y openssh-server # samba smbclient
## Install and remove base packages
sudo apt install -y ttf-mscorefonts-installer fonts-noto fonts-crosextra-carlito fonts-crosextra-caladea fonts-croscore fonts-firacode fonts-inter
sudo apt purge -y 'libreoffice*'
sudo apt install -y vim
#sudo apt purge -y firefox-esr
sudo apt install -y gstreamer1.0-tools gstreamer1.0-plugins-base gstreamer1.0-plugins-good gstreamer1.0-plugins-bad gstreamer1.0-plugins-ugly libavcodec-extra gstreamer1.0-libav ffmpeg
## Only for MacBook Pro
if grep -qi apple /sys/class/dmi/id/sys_vendor 2>/dev/null; then
    echo "Apple hardware detected"
    sudo apt install -y mbpfan
    echo "Check wifi before installing drivers"
    #sudo apt install dkms broadcom-sta-dkms
fi
## Touchscreen and convertible laptop support
sudo apt install -y iio-sensor-proxy libinput-tools
## Firmware updates
sudo apt install -y fwupd
## Login theme
sudo apt install -y plymouth plymouth-themes
#sudo plymouth-set-default-theme -R bgrt
#sudo vi /etc/default/grub
# add "quiet splash" to GRUB_CMDLINE_LINUX_DEFAULT
# set GRUB_TIMEOUT_STYLE to "hidden"
# set GRUB_TIMEOUT to 2
#sudo update-grub
## Add flatpak support
sudo apt install -y flatpak
sudo flatpak remote-add --system --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
sudo apt install -y gnome-software-plugin-flatpak
## Add GNOME Shell extensions
sudo apt install -y gnome-shell-extension-appindicator gnome-shell-extension-desktop-icons-ng gnome-shell-extension-manager gnome-shell-extension-drive-menu #gnome-shell-extension-arc-menu gnome-shell-extension-caffeine gnome-shell-extension-dash-to-panel gnome-shell-extension-places-menu gnome-shell-extension-weather
## Replace native DEB packages with flatpaks
sudo apt purge -y papers loupe
sudo flatpak install --system -y flathub org.gnome.Papers org.gnome.Loupe org.gnome.Maps org.gnome.Showtime #org.gnome.Evolution org.gnome.clocks org.gnome.Calculator org.gnome.Contacts org.gnome.Calendar org.gnome.Weather
## Set Software to prefer flatpak
# gsettings get org.gnome.software packaging-format-preference
gsettings set org.gnome.software packaging-format-preference "['flatpak:flathub', 'flatpak', 'deb']"
# Unattended upgrades
#sudo apt install -y unattended-upgrades
#sudo dpkg-reconfigure unattended-upgrades
# Final cleanup
sudo apt clean && sudo apt autoclean && sudo apt autoremove
