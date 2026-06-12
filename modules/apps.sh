#!/bin/bash

echo "--- [5/8] Installing Apps ---"

# ─── Sublime Text ────────────────────────────────────────
echo "Installing Sublime Text..."
wget -qO - https://download.sublimetext.com/sublimehq-pub.gpg | \
    gpg --dearmor | sudo tee /etc/apt/trusted.gpg.d/sublimehq-archive.gpg > /dev/null
echo "deb https://download.sublimetext.com/ apt/stable/" | \
    sudo tee /etc/apt/sources.list.d/sublime-text.list
sudo apt update
sudo apt install -y sublime-text
echo "Sublime Text installed. Run with: subl"

# ─── Cursor IDE ──────────────────────────────────────────
echo "Installing Cursor IDE..."
wget -O ~/Downloads/cursor.AppImage "https://downloader.cursor.sh/linux/appImage/x64"
chmod +x ~/Downloads/cursor.AppImage
sudo mv ~/Downloads/cursor.AppImage /usr/local/bin/cursor
echo "Cursor installed. Run with: cursor"

# ─── Google Chrome ───────────────────────────────────────
echo "Installing Google Chrome..."
wget -O ~/Downloads/chrome.deb "https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb"
sudo apt install -y ~/Downloads/chrome.deb
rm ~/Downloads/chrome.deb
echo "Google Chrome installed."

echo "Apps installation done."
