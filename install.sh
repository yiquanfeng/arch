net_passwd="free741114444"
net_ssid="yiquanfeng"
disk1 ="/dev/nvme0n1"
disk2 ="/dev/nvme1n1"

## connect to internet
iwctl station wlan0 scan
iwctl --passphrase $net_passwd station wlan0 connect $net_ssid

# gpt partion table
parted -s $disk1 mklabel gpt
parted -s $disk2 mklabel gpt
parted -s $disk1 mkpart gpt fat32 1MB 1GB
parted -s $disk1 set 1 esp on
parted -s $disk1 mkpart gpt swap 1GB 17GB
mkswap /dev/nvme0n1p2
parted -s $disk1 mkpart gpt btrfs 17GB 100%
parted -s $disk2 mkpart gpt btrfs 0% 100%
## mount and enter
mount /dev/nvme0n1p3 /mnt
mount /dev/nvme1n1p1 /mnt/boot --mkdir
swapon /dev/nvme0n1p2
### prepare before entering
## pacman mirrorlist
echo "Server = http://mirrors.bfsu.edu.cn/archlinux/\$repo/os/\$arch" > /etc/pacman.d/mirrorlist
pacman -S archlinux-keyring --noconfirm
pacstrap /mnt base linux linux-firmware amd-ucode btrfs-progs vim sudo networkmanager dhcpcd efibootmgr grub base-devel git --noconfirm
genfstab -U /mnt > /mnt/etc/fstab
arch-chroot /mnt
# time
ln -sf /usr/share/zoneinfo/Asia/Shanghai /etc/localtime
hwclock --systohc
# locale
sed -i "s/#en_US.UTF-8 UTF-8/en_US.UTF-8 UTF-8/" /etc/locale.gen
locale-gen
echo "LANG=en_US.UTF-8" > /etc/locale.conf

echo "archlinux" > /etc/hostname
passwd
grub-install --target=x86_64-efi --efi-directory=/boot --bootloader-id=GRUB
grub-mkconfig -o /boot/grub/grub.cfg
## network 

## user add
useradd -mG wheel -s /bin/fish spriple

## archlinuxcn repo
echo "[archlinuxcn]" >> /etc/pacman.conf
echo "Server = https://mirrors.bfsu.edu.cn/archlinuxcn/\$arch" >> /etc/pacman.conf
pacman -Syu archlinuxcn-keyring --noconfirm

## sudoers
sed -i "s/# %wheel ALL=(ALL:ALL) : ALL/%wheel ALL=(ALL:ALL) : ALL/" /etc/sudoers

