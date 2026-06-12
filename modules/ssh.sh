#!/bin/bash

echo "--- [6/8] SSH Server Setup ---"

# Enable and start SSH
sudo systemctl enable ssh
sudo systemctl start ssh

# Allow SSH through firewall
sudo ufw allow OpenSSH
sudo ufw --force enable

# Show status and IP
echo "SSH server is running."
echo "Your IP address:"
ip a | grep "inet " | grep -v "127.0.0.1"
echo "Connect from another machine with: ssh $USER@<ip_above>"
