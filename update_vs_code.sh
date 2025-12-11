#!/bin/bash

# Script to automatically update Visual Studio Code on Ubuntu/Linux

echo "🚀 Starting VS Code Update..."

# Check if code command exists
if ! command -v code &> /dev/null
then
    echo "❌ VS Code not found! Installing repo and VS Code first..."

    # Import Microsoft GPG key
    wget -qO- https://packages.microsoft.com/keys/microsoft.asc | gpg --dearmor > microsoft.gpg
    sudo install -o root -g root -m 644 microsoft.gpg /etc/apt/trusted.gpg.d/
    rm microsoft.gpg

    # Add VS Code repository
    sudo sh -c 'echo "deb [arch=amd64] https://packages.microsoft.com/repos/code stable main" > /etc/apt/sources.list.d/vscode.list'

    echo "📦 Repository added. Installing VS Code..."
fi

# Update system repos
sudo apt update -y

# Upgrade VS Code
sudo apt install --only-upgrade code -y

echo "✨ VS Code Updated Successfully!"
code --version
