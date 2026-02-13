#!/bin/bash

# Define VS Code User directory based on OS
if [[ "$OSTYPE" == "darwin"* ]]; then
    # macOS
    VSCODE_USER_DIR="$HOME/Library/Application Support/Code/User"
elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
    # Linux
    VSCODE_USER_DIR="$HOME/.config/Code/User"
else
    # Windows (generic fallback, manual copy recommended)
    echo "Unsupported OS for automatic copy. Please copy files manually to %APPDATA%\Code\User"
    exit 1
fi

echo "Restoring VS Code settings to $VSCODE_USER_DIR..."

# Create directory if it doesn't exist
mkdir -p "$VSCODE_USER_DIR"

# Copy settings
cp settings.json "$VSCODE_USER_DIR/"
echo "Copied settings.json"

if [ -f "keybindings.json" ]; then
    cp keybindings.json "$VSCODE_USER_DIR/"
    echo "Copied keybindings.json"
fi

if [ -d "snippets" ]; then
    cp -r snippets "$VSCODE_USER_DIR/"
    echo "Copied snippets"
fi

# Install extensions
if [ -f "extensions.txt" ]; then
    echo "Installing extensions..."
    while read extension; do
        if [ ! -z "$extension" ]; then
            code --install-extension "$extension"
        fi
    done < extensions.txt
fi

echo "Done! Please restart VS Code."
