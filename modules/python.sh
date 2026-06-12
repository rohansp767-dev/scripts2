#!/bin/bash

echo "--- [3/8] Python Setup ---"

# Upgrade pip
python3 -m pip install --upgrade pip

# Install virtualenv
python3 -m pip install --user virtualenv

# Create environments folder
mkdir -p ~/environments

# Create base virtual environment
python3 -m venv ~/environments/base

# Activate and install common packages
source ~/environments/base/bin/activate
pip install --upgrade pip
pip install \
    numpy \
    pandas \
    requests \
    flask \
    django \
    sqlalchemy \
    pytest \
    black \
    flake8
deactivate

# Install from requirements.txt if it exists
if [ -f "requirements.txt" ]; then
    echo "Found requirements.txt — installing packages..."
    source ~/environments/base/bin/activate
    pip install -r requirements.txt
    deactivate
else
    echo "No requirements.txt found — skipping"
fi

echo "Python setup done. Activate with: source ~/environments/base/bin/activate"
