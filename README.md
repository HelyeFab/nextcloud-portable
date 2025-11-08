# Nextcloud AppImage Setup for Ubuntu

This package provides a complete solution for running Nextcloud AppImage on Ubuntu with SSL certificate fixes and desktop integration.

## Problem Solved

The Nextcloud AppImage often fails with SSL/TLS connection errors due to:
- Bundled SSL certificates being outdated
- Qt not using system certificate store
- Shared memory conflicts on repeated launches
- Missing desktop integration

## Contents

- `Nextcloud-3.17.3-x86_64.AppImage` - The Nextcloud desktop client
- `launch-nextcloud.sh` - Launch script with SSL fixes
- `install.sh` - Automated installation script
- `uninstall.sh` - Clean removal script
- `README.md` - This documentation

## Quick Installation

1. **Download this entire folder** to any Ubuntu machine
2. **Run the installer:**
   ```bash
   cd /path/to/nextcloud-app/
   chmod +x install.sh
   ./install.sh
   ```

That's it! Nextcloud will be:
- ✅ Fixed for SSL certificate issues
- ✅ Available in your application launcher
- ✅ Set to start automatically on login

## Manual Installation Steps

If you prefer to understand what's happening:

### 1. Make Scripts Executable
```bash
chmod +x Nextcloud-3.17.3-x86_64.AppImage
chmod +x launch-nextcloud.sh
```

### 2. Test the Launch Script
```bash
./launch-nextcloud.sh
```

### 3. Create Desktop Entry
```bash
cat > ~/.local/share/applications/nextcloud.desktop << 'EOF'
[Desktop Entry]
Version=1.0
Type=Application
Name=Nextcloud
Comment=Nextcloud desktop synchronization client
Exec=/path/to/nextcloud-app/launch-nextcloud.sh
Icon=Nextcloud
Terminal=false
Categories=Network;FileTransfer;
StartupNotify=true
MimeType=application/vnd.nextcloud;
EOF

chmod +x ~/.local/share/applications/nextcloud.desktop
update-desktop-database ~/.local/share/applications/
```

### 4. Set Up Auto-Start (Optional)
```bash
mkdir -p ~/.config/autostart
cat > ~/.config/autostart/nextcloud.desktop << 'EOF'
[Desktop Entry]
Type=Application
Name=Nextcloud
Comment=Nextcloud desktop synchronization client
Exec=/path/to/nextcloud-app/launch-nextcloud.sh --background
Icon=Nextcloud
Terminal=false
Categories=Network;FileTransfer;
StartupNotify=false
Hidden=false
X-GNOME-Autostart-enabled=true
X-KDE-autostart-after=panel
EOF

chmod +x ~/.config/autostart/nextcloud.desktop
```

## Technical Details

### SSL Certificate Fix
The launch script sets these environment variables:
- `SSL_CERT_FILE=/etc/ssl/certs/ca-certificates.crt`
- `SSL_CERT_DIR=/etc/ssl/certs`
- `QT_TLS_USE_SYSTEM_CERTIFICATES=1`

### Process Management
The script handles:
- Killing existing Nextcloud processes
- Cleaning shared memory segments
- Removing lock files and sockets
- Waiting for clean shutdown

### Common SSL Error Messages Fixed
- "Failed to connect to the secure server address"
- "Connection failed"
- "TLS/SSL certificate errors"
- "QSharedMemory::handle: doesn't exist"

## Usage

### Launch Nextcloud
- **From launcher:** Search for "Nextcloud"
- **From terminal:** `./launch-nextcloud.sh`
- **Background mode:** `./launch-nextcloud.sh --background`

### Disable Auto-Start
```bash
rm ~/.config/autostart/nextcloud.desktop
```

### Complete Removal
```bash
./uninstall.sh
```

## Troubleshooting

### Still Getting SSL Errors?
1. Ensure your system certificates are up to date:
   ```bash
   sudo apt update && sudo apt upgrade ca-certificates
   ```

2. Check if the server certificate is valid:
   ```bash
   openssl s_client -connect your-nextcloud-server.com:443 -verify_return_error
   ```

### Application Won't Start
1. Check if another instance is running:
   ```bash
   ps aux | grep -i nextcloud
   ```

2. Force kill all instances:
   ```bash
   killall -9 Nextcloud nextcloud
   ```

3. Clear shared memory:
   ```bash
   ipcs -m | awk '/nextcloud|Nextcloud/ {print $2}' | xargs -r ipcrm -m
   ```

### Migration Errors
If you see config migration errors:
```bash
# Move any remaining files manually
mv ~/.local/share/Nextcloud/* ~/.config/Nextcloud/ 2>/dev/null || true
rmdir ~/.local/share/Nextcloud 2>/dev/null || true
```

## System Requirements

- Ubuntu 20.04 or later
- X11 or Wayland desktop environment
- Network connection for SSL certificate validation

## File Locations

After installation:
- **Desktop Entry:** `~/.local/share/applications/nextcloud.desktop`
- **Auto-start:** `~/.config/autostart/nextcloud.desktop`
- **Configuration:** `~/.config/Nextcloud/`
- **Cache:** `~/.cache/Nextcloud/`

## License

This setup package uses the official Nextcloud desktop client AppImage.
- Nextcloud Desktop Client: AGPLv3
- Setup scripts: MIT License

## Support

For Nextcloud-specific issues, visit: https://help.nextcloud.com/

For AppImage issues, check: https://appimage.org/