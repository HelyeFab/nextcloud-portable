#!/bin/bash
# Nextcloud Desktop Client - Portable Setup Script
# This script sets up the Nextcloud desktop client with identical configuration on any machine
# Usage: ./setup-on-new-machine.sh

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
NEXTCLOUD_SERVER="https://nextcloud.appsparkle.org"
SYNC_FOLDER="$HOME/NextCloudSync"
APPIMAGE_VERSION="3.17.3"

echo -e "${BLUE}╔════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║   Nextcloud Desktop Client - Portable Setup v1.0     ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════════════════╝${NC}"
echo ""

# Get the directory where this script is located
INSTALL_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
APPIMAGE_PATH="$INSTALL_DIR/Nextcloud-${APPIMAGE_VERSION}-x86_64.AppImage"
LAUNCH_SCRIPT="$INSTALL_DIR/launch-nextcloud.sh"

# Step 1: Check prerequisites
echo -e "${YELLOW}[1/6] Checking prerequisites...${NC}"

if [[ ! -f "$APPIMAGE_PATH" ]]; then
    echo -e "${RED}✗ Error: Nextcloud AppImage not found at $APPIMAGE_PATH${NC}"
    echo "Please download the Nextcloud AppImage and place it in this directory."
    exit 1
fi

if [[ ! -f "$LAUNCH_SCRIPT" ]]; then
    echo -e "${RED}✗ Error: launch-nextcloud.sh not found${NC}"
    exit 1
fi

echo -e "${GREEN}✓ All required files found${NC}"

# Step 2: Stop any running instances
echo -e "${YELLOW}[2/6] Stopping any running Nextcloud instances...${NC}"
pkill -f Nextcloud 2>/dev/null || true
killall -9 nextcloud 2>/dev/null || true
killall -9 Nextcloud 2>/dev/null || true
sleep 2
echo -e "${GREEN}✓ Cleaned up existing instances${NC}"

# Step 3: Make scripts executable
echo -e "${YELLOW}[3/6] Setting up executables...${NC}"
chmod +x "$APPIMAGE_PATH"
chmod +x "$LAUNCH_SCRIPT"
echo -e "${GREEN}✓ Made scripts executable${NC}"

# Step 4: Create sync folder
echo -e "${YELLOW}[4/6] Creating sync folder...${NC}"
mkdir -p "$SYNC_FOLDER"
echo -e "${GREEN}✓ Created: $SYNC_FOLDER${NC}"

# Step 5: Create desktop integration
echo -e "${YELLOW}[5/6] Setting up desktop integration...${NC}"

# Create directories
mkdir -p ~/.local/share/applications
mkdir -p ~/.config/autostart

# Create desktop entry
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
    update-desktop-database ~/.local/share/applications/ 2>/dev/null || true
fi

echo -e "${GREEN}✓ Desktop integration complete${NC}"

# Step 6: Create initial configuration
echo -e "${YELLOW}[6/6] Creating configuration template...${NC}"

mkdir -p ~/.config/Nextcloud

cat > ~/.config/Nextcloud/nextcloud.cfg << 'EOF'
[General]
confirmExternalStorage=true
isVfsEnabled=false
launchOnSystemStartup=true
newBigFolderSizeLimit=500
optionalServerNotifications=true
promptDeleteAllFiles=false
showCallNotifications=true
showChatNotifications=true
showInExplorerNavigationPane=false
useNewBigFolderSizeLimit=true

[Settings]
EOF

echo -e "${GREEN}✓ Configuration template created${NC}"

echo ""
echo -e "${GREEN}╔════════════════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║              Setup Complete!                           ║${NC}"
echo -e "${GREEN}╚════════════════════════════════════════════════════════╝${NC}"
echo ""
echo -e "${BLUE}Next Steps:${NC}"
echo ""
echo -e "1. ${YELLOW}Launch Nextcloud:${NC}"
echo -e "   $LAUNCH_SCRIPT"
echo ""
echo -e "2. ${YELLOW}Login to your account:${NC}"
echo -e "   Server: ${GREEN}${NEXTCLOUD_SERVER}${NC}"
echo -e "   The browser will open for authentication"
echo ""
echo -e "3. ${YELLOW}Configure sync folder:${NC}"
echo -e "   Choose: ${GREEN}${SYNC_FOLDER}${NC}"
echo -e "   (This will be suggested automatically)"
echo ""
echo -e "${BLUE}Features configured:${NC}"
echo "  ✓ SSL certificate fixes applied"
echo "  ✓ Auto-start on login enabled"
echo "  ✓ Desktop launcher created"
echo "  ✓ System tray integration"
echo "  ✓ Sync folder: $SYNC_FOLDER"
echo ""
echo -e "${YELLOW}To launch now:${NC}"
echo "  $LAUNCH_SCRIPT"
echo ""
echo -e "${YELLOW}To disable auto-start:${NC}"
echo "  rm ~/.config/autostart/nextcloud.desktop"
echo ""
