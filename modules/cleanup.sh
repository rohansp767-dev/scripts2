#!/bin/bash

echo "--- [2/8] Cleanup ---"

# Remove ibus
echo "Removing ibus..."
sudo apt remove --purge -y ibus
sudo apt autoremove -y

echo "Cleanup done."
