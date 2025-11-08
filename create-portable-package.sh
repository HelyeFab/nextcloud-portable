#!/bin/bash
# Create a portable package of the Nextcloud desktop client
# This creates a zip file that can be extracted and run on any Linux machine

set -e

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PACKAGE_NAME="nextcloud-portable-$(date +%Y%m%d).tar.gz"
TEMP_DIR="/tmp/nextcloud-portable-$$"

echo -e "${BLUE}Creating portable Nextcloud package...${NC}"
echo ""

# Create temporary directory
mkdir -p "$TEMP_DIR/nextcloud-app"

# Copy required files
echo -e "${YELLOW}Copying files...${NC}"
cp "$SCRIPT_DIR/Nextcloud-3.17.3-x86_64.AppImage" "$TEMP_DIR/nextcloud-app/"
cp "$SCRIPT_DIR/launch-nextcloud.sh" "$TEMP_DIR/nextcloud-app/"
cp "$SCRIPT_DIR/setup-on-new-machine.sh" "$TEMP_DIR/nextcloud-app/"
cp "$SCRIPT_DIR/uninstall.sh" "$TEMP_DIR/nextcloud-app/"
cp "$SCRIPT_DIR/SETUP-GUIDE.md" "$TEMP_DIR/nextcloud-app/"

# Create a quick start README
cat > "$TEMP_DIR/nextcloud-app/QUICKSTART.txt" << 'EOF'
═══════════════════════════════════════════════════════════
  Nextcloud Desktop Client - Portable Package
═══════════════════════════════════════════════════════════

QUICK START:

1. Extract this archive
2. Open terminal in the extracted folder
3. Run: chmod +x setup-on-new-machine.sh
4. Run: ./setup-on-new-machine.sh
5. Run: ./launch-nextcloud.sh
6. Login and configure sync folder

Server: https://nextcloud.appsparkle.org
Sync Folder: ~/NextCloudSync

For detailed instructions, see SETUP-GUIDE.md

═══════════════════════════════════════════════════════════
EOF

# Make scripts executable
chmod +x "$TEMP_DIR/nextcloud-app/"*.sh
chmod +x "$TEMP_DIR/nextcloud-app/"*.AppImage

# Create archive
echo -e "${YELLOW}Creating archive...${NC}"
cd "$TEMP_DIR"
tar czf "$SCRIPT_DIR/$PACKAGE_NAME" nextcloud-app/

# Cleanup
rm -rf "$TEMP_DIR"

# Calculate size
SIZE=$(du -h "$SCRIPT_DIR/$PACKAGE_NAME" | cut -f1)

echo ""
echo -e "${GREEN}✓ Package created successfully!${NC}"
echo ""
echo -e "${BLUE}Package:${NC} $PACKAGE_NAME"
echo -e "${BLUE}Size:${NC} $SIZE"
echo -e "${BLUE}Location:${NC} $SCRIPT_DIR/$PACKAGE_NAME"
echo ""
echo -e "${YELLOW}To use on another machine:${NC}"
echo "  1. Copy $PACKAGE_NAME to the new machine"
echo "  2. Extract: tar xzf $PACKAGE_NAME"
echo "  3. cd nextcloud-app"
echo "  4. ./setup-on-new-machine.sh"
echo ""
echo -e "${GREEN}Package contents:${NC}"
tar tzf "$SCRIPT_DIR/$PACKAGE_NAME" | sed 's/^/  /'
echo ""
