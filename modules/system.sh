#!/bin/bash

echo "--- [1/8] System Update & Core Packages ---"

if [ "$OS" = "ubuntu" ] || [ "$OS" = "debian" ]; then
    sudo apt update && sudo apt upgrade -y
    sudo apt install -y \
        curl wget git vim nano unzip zip \
        build-essential gcc g++ make cmake \
        python3 python3-pip python3-venv python3-dev \
        nodejs npm \
        net-tools openssh-server ufw \
        htop neofetch tree \
        libssl-dev libffi-dev \
        meld gparted terminator \
        ubuntu-restricted-extras

elif [ "$OS" = "fedora" ]; then
    sudo dnf update -y
    sudo dnf install -y \
        curl wget git vim nano unzip zip \
        gcc g++ make cmake \
        python3 python3-pip python3-devel \
        nodejs npm \
        net-tools openssh ufw \
        htop neofetch tree \
        openssl-devel libffi-devel \
        meld gparted terminator

elif [ "$OS" = "arch" ]; then
    sudo pacman -Syu --noconfirm
    sudo pacman -S --noconfirm \
        curl wget git vim nano unzip zip \
        base-devel gcc make cmake \
        python python-pip \
        nodejs npm \
        net-tools openssh ufw \
        htop neofetch tree \
        openssl libffi \
        meld gparted terminator

else
    echo "Unsupported OS: $OS"
    exit 1
fi

echo "System packages installed."
