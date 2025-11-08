#!/bin/bash
# Nextcloud AppImage Uninstaller
# Removes desktop integration and configuration files

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}Nextcloud AppImage Uninstaller${NC}"
echo "=================================="

# Kill any running instances
echo -e "${YELLOW}Stopping Nextcloud...${NC}"
pkill -f Nextcloud 2>/dev/null
killall -9 nextcloud 2>/dev/null
killall -9 Nextcloud 2>/dev/null

# Remove desktop entries
echo -e "${YELLOW}Removing desktop entries...${NC}"
rm -f ~/.local/share/applications/nextcloud.desktop
rm -f ~/.config/autostart/nextcloud.desktop

# Update desktop database
if command -v update-desktop-database &> /dev/null; then
    update-desktop-database ~/.local/share/applications/
fi

# Ask about configuration
echo ""
read -p "Do you want to remove Nextcloud configuration and data? (y/N): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo -e "${YELLOW}Removing configuration...${NC}"
    rm -rf ~/.config/Nextcloud
    rm -rf ~/.local/share/Nextcloud
    rm -rf ~/.cache/Nextcloud
    echo "✓ Configuration removed"
else
    echo "Configuration kept (can be found in ~/.config/Nextcloud)"
fi

echo ""
echo -e "${GREEN}Uninstall complete!${NC}"
echo ""
echo "Note: The AppImage files in this directory were not removed."
echo "You can safely delete this entire directory if no longer needed."