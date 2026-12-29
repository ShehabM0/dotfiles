#!/usr/bin/env bash

# su -
# apt instal sudo
# usermod -aG sudo shehab
# exit

RED='\033[0;31m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

die() { echo -e "${RED}ERROR: $*${NC}" >&2; exit 1; }
msg() { echo -e "${CYAN}$*${NC}"; }

PACKAGES=(
    xorg xinit xterm x11-xserver-utils x11-utils
    libx11-dev libxft-dev libxinerama-dev libxrandr-dev libfontconfig1-dev libfreetype-dev libxext-dev libxrender-dev
    fonts-noto fonts-jetbrains-mono
    build-essential cmake meson ninja-build
    pavucontrol pipewire wireplumber pipewire-pulse pipewire-audio
    network-manager
    suckless-tools alacritty picom feh arandr flameshot
    git curl wget unzip tar
    tmux neovim batcat eza btop rsync
    ffmpeg mpv
    xclip xsel
    gdb clang clangd openjdk-25-jdk python3
    firefox-esr evince inkscape
)

sudo apt-get update
sudo apt-get install -y "${PACKAGES[@]}" || die "Package installation failed"

font_dir="$HOME/.local/share/fonts/JetBrainsMonoNF"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

wget -O "$tmp/font.zip" \
  https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.zip
mkdir -p "$font_dir"
unzip -o "$tmp/font.zip" -d "$font_dir"
fc-cache -f

