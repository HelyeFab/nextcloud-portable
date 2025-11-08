#!/bin/bash
# Nextcloud AppImage Installer
# Automatically sets up Nextcloud AppImage with SSL fixes and desktop integration

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Get the directory where this script is located
INSTALL_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
APPIMAGE_PATH="$INSTALL_DIR/Nextcloud-3.17.3-x86_64.AppImage"
LAUNCH_SCRIPT="$INSTALL_DIR/launch-nextcloud.sh"

echo -e "${GREEN}Nextcloud AppImage Installer${NC}"
echo "=================================="

# Check if AppImage exists
if [[ ! -f "$APPIMAGE_PATH" ]]; then
    echo -e "${RED}Error: Nextcloud AppImage not found at $APPIMAGE_PATH${NC}"
    echo "Please download the Nextcloud AppImage and place it in this directory."
    exit 1
fi

# Check if launch script exists
if [[ ! -f "$LAUNCH_SCRIPT" ]]; then
    echo -e "${RED}Error: launch-nextcloud.sh not found${NC}"
    exit 1
fi

echo -e "${YELLOW}Setting up Nextcloud AppImage...${NC}"

# Make scripts executable
chmod +x "$APPIMAGE_PATH"
chmod +x "$LAUNCH_SCRIPT"

# Create directories
mkdir -p ~/.local/share/applications
mkdir -p ~/.config/autostart

# Create desktop entry
echo -e "${YELLOW}Creating desktop entry...${NC}"
cat > ~/.local/share/applications/nextcloud.desktop << EOF
[Desktop Entry]
Version=1.0
Type=Application
Name=Nextcloud
Comment=Nextcloud desktop synchronization client
Exec=$LAUNCH_SCRIPT
Icon=Nextcloud
Terminal=false
Categories=Network;FileTransfer;
StartupNotify=true
MimeType=application/vnd.nextcloud;
EOF

chmod +x ~/.local/share/applications/nextcloud.desktop

# Create autostart entry
echo -e "${YELLOW}Setting up auto-start...${NC}"
cat > ~/.config/autostart/nextcloud.desktop << EOF
[Desktop Entry]
Type=Application
Name=Nextcloud
Comment=Nextcloud desktop synchronization client
Exec=$LAUNCH_SCRIPT --background
Icon=Nextcloud
Terminal=false
Categories=Network;FileTransfer;
StartupNotify=false
Hidden=false
X-GNOME-Autostart-enabled=true
X-KDE-autostart-after=panel
EOF

chmod +x ~/.config/autostart/nextcloud.desktop

# Update desktop database
if command -v update-desktop-database &> /dev/null; then
    update-desktop-database ~/.local/share/applications/
fi

echo -e "${GREEN}Installation complete!${NC}"
echo ""
echo "✓ Nextcloud AppImage configured with SSL fixes"
echo "✓ Desktop entry created (search for 'Nextcloud' in your app launcher)"
echo "✓ Auto-start enabled (will start on login)"
echo ""
echo -e "${YELLOW}To launch Nextcloud now:${NC}"
echo "  $LAUNCH_SCRIPT"
echo ""
echo -e "${YELLOW}To disable auto-start:${NC}"
echo "  rm ~/.config/autostart/nextcloud.desktop"
echo ""
echo -e "${YELLOW}To uninstall:${NC}"
echo "  Run: $INSTALL_DIR/uninstall.sh"