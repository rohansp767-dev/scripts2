#!/bin/bash

echo "--- [8/8] Cloning Git Repos ---"

# Create projects folder
mkdir -p ~/projects
mkdir -p ~/environments
mkdir -p ~/scripts

# Clone from repos.txt if it exists
if [ -f "repos.txt" ]; then
    echo "Found repos.txt — cloning repos..."
    cd ~/projects
    while IFS= read -r repo; do
        # Skip empty lines and comments
        [[ -z "$repo" || "$repo" == \#* ]] && continue
        echo "Cloning $repo..."
        git clone "$repo"
    done < repos.txt
    echo "All repos cloned to ~/projects"
else
    echo "No repos.txt found — skipping"
    echo "To use this feature, create a repos.txt file with one repo URL per line"
fi

echo "Folder structure ready:"
echo "  ~/projects     — your code"
echo "  ~/environments — python virtual environments"
echo "  ~/scripts      — your scripts"
