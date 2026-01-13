#!/bin/bash
# install dependencies for all agents
# this script installs all required dependencies for the agents

set -e

echo "Installing agent dependencies..."

# check OS
if [[ "$OSTYPE" == "darwin"* ]]; then
    echo "Detected macOS"
    
    # install homebrew if not installed
    if ! command -v brew &> /dev/null; then
        echo "Installing Homebrew..."
        /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    fi
    
    # install dependencies
    echo "Installing jq..."
    brew install jq || true
    
    echo "Installing GitHub CLI..."
    brew install gh || true
    
elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
    echo "Detected Linux"
    
    # install jq
    echo "Installing jq..."
    sudo apt-get update
    sudo apt-get install -y jq
    
    # install github cli
    echo "Installing GitHub CLI..."
    curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | sudo dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg
    echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null
    sudo apt-get update
    sudo apt-get install -y gh
fi

# check for auggie cli
if ! command -v auggie &> /dev/null; then
    echo "Warning: Auggie CLI not found"
    echo "Please install Auggie CLI from: https://auggie.sh"
else
    echo "Auggie CLI found"
fi

# check for git
if ! command -v git &> /dev/null; then
    echo "Error: Git not found. Please install Git."
    exit 1
else
    echo "Git found"
fi

echo ""
echo "Dependency installation complete"
echo ""
echo "Installed:"
echo "  - jq"
echo "  - GitHub CLI (gh)"
echo "  - Git"
echo ""
echo "Please ensure Auggie CLI is installed separately."
