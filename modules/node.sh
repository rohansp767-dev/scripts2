#!/bin/bash

echo "--- [4/8] Node.js Setup ---"

# Install NVM
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash

# Load NVM
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

# Install latest LTS version
nvm install --lts
nvm use --lts

# Install global packages
npm install -g nodemon pm2 typescript

echo "Node.js setup done."
echo "Node version: $(node -v)"
echo "NPM version: $(npm -v)"
