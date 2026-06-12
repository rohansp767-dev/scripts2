#!/bin/bash

echo "--- [7/8] Git Setup ---"

# ─── Git Config ──────────────────────────────────────────
read -p "Enter your Git username: " git_username
read -p "Enter your Git email: " git_email

git config --global user.name "$git_username"
git config --global user.email "$git_email"
git config --global core.editor vim
git config --global init.defaultBranch main

echo "Git configured for $git_username"

# ─── Bash Git Prompt ─────────────────────────────────────
echo "Installing bash git prompt..."
git clone https://github.com/magicmonty/bash-git-prompt.git ~/.bash-git-prompt --depth=1

cat << 'EOF' >> ~/.bashrc

# Bash Git Prompt
if [ -f "$HOME/.bash-git-prompt/gitprompt.sh" ]; then
    GIT_PROMPT_ONLY_IN_REPO=1
    source "$HOME/.bash-git-prompt/gitprompt.sh"
fi
EOF

echo "Git prompt installed — restart terminal to activate it"
echo "It will show branch name and status when inside a git repo"
