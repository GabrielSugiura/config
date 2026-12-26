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

emerge eselect-repository

eselect repository enable guru
eselect repository enable hyproverlay
eselect repository enable steam-overlay

emaint sync -r guru
emaint sync -r hyproverlay
emaint sync -r steam-overlay

emerge xdg-desktop-portal-hyprland xdg-desktop-portal-gtk
emerge gui-wm/hyprland gui-apps/noctalia
emerge waterfox-bin thunar thunar-volman tumbler ffmpegthumbnailer
emerge gentoolkit eclean-kernel zstandard
emerge dev-lang/gnucobol
emerge dev-lang/rust app-editors/helix app-shells/fish
emerge display-manager-init tuigreet power-profiles-daemon
rc-update add display-manager
rc-update add power-profiles-daemon
emerge gui-apps/wofi app-misc/ranger app-misc/nwg-look fastfetch discord spotify mupdf foot brightnessctl htop
emerge media-fonts/noto media-fonts/noto-cjk media-fonts/noto-emoji media-fonts/liberation-fonts
emerge x11-drivers/nvidia-drivers && echo "modules="nvidia nvidia_modeset nvidia_drm nvidia_uvm"" >> /etc/conf.d/modules

echo "Post Install Finished!"
echo "---------------------------------------"
