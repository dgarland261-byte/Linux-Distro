# Linux-Distro 
Welcome this is my first linux distribution! I'm excited to share it with you. This distribution is designed to be lightweight, user-friendly, and customizable. It comes with a variety of pre-installed software and tools to help you get started quickly. Whether you're a beginner or an experienced user, I hope you'll find this distribution useful and enjoyable. Feel free to explore, provide feedback, and contribute to its development!

## Build a modern Ubuntu + KDE live ISO

The build is intended for Ubuntu 24.04 (Noble Numbat) on amd64:

```sh
sudo apt update
sudo apt install live-build debootstrap xorriso syslinux-utils casper \
    grub-pc-bin grub-efi-amd64-bin
./build.sh
```

The resulting `live-image-amd64.hybrid.iso` is bootable from BIOS or UEFI. It can be written to a USB drive with Balena Etcher or:

```sh
sudo dd if=live-image-amd64.hybrid.iso of=/dev/sdX bs=4M status=progress conv=fsync
```

