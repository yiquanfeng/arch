systemctl enable --now NetworkManager.service
systemctl enable --now sshd

## window manager 
pacman -Syu niri --noconfirm
## app launcher
pacman -Syu fuzzel --noconfirm
## message tray
pacman -Syu mako --noconfirm
## tile manager
pacman -Syu waybar --noconfirm
## terminal emulator
pacman -Syu kitty --noconfirm
## 
pacman -Syu swaybg swayidle swaylock --noconfirm

## font config
pacman -Syu ttf-jetbrains-mono-nerd adobe-source-code-pro-fonts --noconfirm

## daily use applications
pacman -Syu zen-browser clash-verge-rev-bin  --noconfirm

## input method
## audio system
## editors
pacman -Syu visual-studio-code-bin obsidian --noconfirm

pacman -Syu fish --noconfirm
chsh -s /bin/fish spriple
## file manager
pacman -Syu yazi --noconfirm
## seed apps
## qbittorrent
## video player
pacman -Syu mpv --noconfirm
## image viewer
## office suite
## pdf viewer
## archive manager
## system monitor
pacman -Syu htop btop nvtop --noconfirm
## firewall
## bluetooth
## telecommunication
pacman -Syu linuxqq 
## gaming
pacman -Syu steam --noconfirm
## virtualization
pacman -Syu virt-manager qemu vde2 ebtables dnsmasq bridge-utils openbsd-netcat libvirt --noconfirm
systemctl enable --now libvirtd.service 

## disk management
pacman -Syu ncdu
## backup tools
## screenshot tools
## recording tools
pacman -Syu obs-studio --noconfirm
## music player
## file sharing
pacman -Syu localsend --noconfirm

## 