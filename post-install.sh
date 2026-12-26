#! /usr/bin/env bash

echo "---------------------------------------"

if (( EUID == 0 )); then
  echo "Running as root"
  echo "Executing Post Gentoo Installation Script"
else
  echo "Running as non root"
  echo "Aborting..."
  echo "---------------------------------------"
  exit 1
fi

# Adding Gentoo overlays

emerge eselect-repository

eselect repository enable guru
eselect repository enable hyproverlay
eselect repository enable steam-overlay

emaint sync -r guru
emaint sync -r hyproverlay
emaint sync -r steam-overlay

# Userland apps instalation
emerge gui-wm/hyprland gui-apps/noctalia
emerge waterfox-bin thunar thunar-volman tumbler ffmpegthumbnailer
emerge gui-apps/wofi app-misc/ranger app-misc/nwg-look fastfetch discord spotify mupdf foot 
emerge display-manager-init tuigreet power-profiles-daemon

# Terminal utilities and programs extra backend features instalation
emerge xdg-desktop-portal-hyprland xdg-desktop-portal-gtk brightnessctl 
emerge gentoolkit eclean-kernel zstandard
emerge dev-lang/gnucobol
emerge htop dev-lang/rust app-editors/helix app-shells/fish

rc-update add display-manager
rc-update add power-profiles-daemon

# Fonts Instalation
emerge media-fonts/noto media-fonts/noto-cjk media-fonts/noto-emoji media-fonts/liberation-fonts

# Nvidia GPU Setup to load modules properly
emerge x11-drivers/nvidia-drivers 
touch /etc/local.d/nvidia.start
echo "#!/bin/sh" >> /etc/local.d/nvidia.start
echo "/usr/bin/nvidia-modprobe -m -u" >> /etc/local.d/nvidia.start
chmod +x /etc/local.d/nvidia.start

echo "options nvidia_drm modeset=1 fbdev=1" >> /etc/modprobe.d/nvidia.conf
echo "options nvidia NVreg_EnableResizableBar=1" >> /etc/modprobe.d/nvidia.conf


echo "Post Install Finished!"
echo "---------------------------------------"
