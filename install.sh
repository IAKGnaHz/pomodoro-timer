#!/bin/bash

# Pomodoro Timer Installation Script
# This script will install the pomodoro timer to your system

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}═══════════════════════════════════════${NC}"
echo -e "${GREEN}    🍅 Pomodoro Timer Installer 🍅${NC}"
echo -e "${GREEN}═══════════════════════════════════════${NC}\n"

# Check if running on macOS or Linux
if [[ "$OSTYPE" == "darwin"* ]]; then
    OS="macOS"
elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
    OS="Linux"
else
    echo -e "${RED}Error: Unsupported operating system${NC}"
    exit 1
fi

echo -e "${YELLOW}Detected OS:${NC} $OS"

# Ask user for installation directory
echo -e "\n${YELLOW}Choose installation location:${NC}"
echo "1) /usr/local/bin (requires sudo, system-wide)"
echo "2) ~/bin (user only, recommended)"
echo "3) Custom location"
read -p "Enter choice [1-3]: " choice

case $choice in
    1)
        INSTALL_DIR="/usr/local/bin"
        NEED_SUDO=true
        ;;
    2)
        INSTALL_DIR="$HOME/bin"
        NEED_SUDO=false
        ;;
    3)
        read -p "Enter custom path: " INSTALL_DIR
        INSTALL_DIR="${INSTALL_DIR/#\~/$HOME}"
        NEED_SUDO=false
        ;;
    *)
        echo -e "${RED}Invalid choice${NC}"
        exit 1
        ;;
esac

# Create directory if it doesn't exist
if [ ! -d "$INSTALL_DIR" ]; then
    echo -e "${YELLOW}Creating directory:${NC} $INSTALL_DIR"
    mkdir -p "$INSTALL_DIR"
fi

# Copy the script
echo -e "${YELLOW}Installing pomodoro timer to:${NC} $INSTALL_DIR"
if [ "$NEED_SUDO" = true ]; then
    sudo cp pomodoro.sh "$INSTALL_DIR/pomodoro"
    sudo chmod +x "$INSTALL_DIR/pomodoro"
else
    cp pomodoro.sh "$INSTALL_DIR/pomodoro"
    chmod +x "$INSTALL_DIR/pomodoro"
fi

# Check if directory is in PATH
if [[ ":$PATH:" != *":$INSTALL_DIR:"* ]]; then
    echo -e "\n${YELLOW}Directory $INSTALL_DIR is not in your PATH${NC}"
    
    # Determine shell config file
    if [ -n "$ZSH_VERSION" ] || [ -f "$HOME/.zshrc" ]; then
        SHELL_CONFIG="$HOME/.zshrc"
        SHELL_NAME="zsh"
    elif [ -n "$BASH_VERSION" ] || [ -f "$HOME/.bashrc" ]; then
        SHELL_CONFIG="$HOME/.bashrc"
        SHELL_NAME="bash"
    else
        SHELL_CONFIG="$HOME/.profile"
        SHELL_NAME="sh"
    fi
    
    echo -e "Would you like to add it to your $SHELL_NAME configuration? (y/n)"
    read -p "> " add_to_path
    
    if [ "$add_to_path" = "y" ] || [ "$add_to_path" = "Y" ]; then
        echo "export PATH=\"$INSTALL_DIR:\$PATH\"" >> "$SHELL_CONFIG"
        echo -e "${GREEN}✓ Added to $SHELL_CONFIG${NC}"
        echo -e "${YELLOW}Please run: source $SHELL_CONFIG${NC}"
        echo -e "Or restart your terminal for changes to take effect"
    fi
fi

# Test the installation
if command -v pomodoro &> /dev/null; then
    echo -e "\n${GREEN}✅ Installation successful!${NC}"
    echo -e "Run ${GREEN}pomodoro -h${NC} to see usage information"
else
    if [[ ":$PATH:" != *":$INSTALL_DIR:"* ]]; then
        echo -e "\n${YELLOW}⚠️  Installation complete but 'pomodoro' command not found${NC}"
        echo -e "Add $INSTALL_DIR to your PATH or use the full path:"
        echo -e "${GREEN}$INSTALL_DIR/pomodoro${NC}"
    else
        echo -e "\n${GREEN}✅ Installation complete!${NC}"
        echo -e "You can now use: ${GREEN}pomodoro${NC}"
    fi
fi

echo -e "\n${GREEN}═══════════════════════════════════════${NC}"
echo -e "${GREEN}    Installation Complete! 🎉${NC}"
echo -e "${GREEN}═══════════════════════════════════════${NC}"
