# Nextcloud Desktop Client - Portable Setup Guide

## 📦 What's in this folder:

- `Nextcloud-3.17.3-x86_64.AppImage` - The Nextcloud desktop client
- `launch-nextcloud.sh` - Launcher with SSL fixes
- `setup-on-new-machine.sh` - **NEW!** One-command setup for new machines
- `install.sh` - Original installer (use setup-on-new-machine.sh instead)
- `uninstall.sh` - Removes Nextcloud from the system

## 🚀 Quick Setup on a New Machine

### Method 1: Copy the whole folder

1. Copy this entire folder to your new machine (USB drive, network share, etc.)
2. On the new machine, open terminal and navigate to this folder
3. Run:
   ```bash
   chmod +x setup-on-new-machine.sh
   ./setup-on-new-machine.sh
   ```
4. Follow the prompts to launch and configure

### Method 2: Create a portable package

Run `create-portable-package.sh` to create a zip file you can copy to other machines:
```bash
./create-portable-package.sh
```

This creates `nextcloud-portable.zip` that you can extract and run on any Linux machine.

## 📋 What the setup script does:

1. ✅ Checks for required files (AppImage, launcher)
2. ✅ Stops any running Nextcloud instances
3. ✅ Makes scripts executable
4. ✅ Creates sync folder at `~/NextCloudSync`
5. ✅ Creates desktop launcher
6. ✅ Enables auto-start on login
7. ✅ Applies SSL certificate fixes
8. ✅ Creates initial configuration

## 🔧 Configuration Details:

### Server URL:
```
https://nextcloud.appsparkle.org
```

### Sync Folder:
```
~/NextCloudSync
```

### Features Enabled:
- ✅ Auto-start on login
- ✅ System tray icon
- ✅ Desktop notifications
- ✅ Call notifications
- ✅ Chat notifications
- ✅ SSL certificate handling
- ✅ Optional server notifications

## 📝 Manual Setup Steps (if automatic setup fails):

1. **Extract/Copy files** to desired location
2. **Make executable**:
   ```bash
   chmod +x Nextcloud-3.17.3-x86_64.AppImage
   chmod +x launch-nextcloud.sh
   ```
3. **Launch**:
   ```bash
   ./launch-nextcloud.sh
   ```
4. **Login** using the web flow authentication
5. **Configure sync folder** - choose `~/NextCloudSync`

## 🖥️ System Requirements:

- Linux (Ubuntu 20.04+, Debian 10+, Fedora 30+, or similar)
- X11 or Wayland display server
- 200MB free disk space (plus space for synced files)
- Internet connection

## 🔐 Security Features:

- Uses system SSL certificates
- Secure OAuth2 authentication (webflow)
- No passwords stored in plain text
- Encrypted credential storage

## 🆘 Troubleshooting:

### SSL Certificate Errors:
The `launch-nextcloud.sh` script automatically handles SSL certificates. If you still get errors:
```bash
export SSL_CERT_FILE=/etc/ssl/certs/ca-certificates.crt
./launch-nextcloud.sh
```

### App Won't Start:
```bash
# Clean up and restart
pkill -f Nextcloud
rm -rf ~/.cache/Nextcloud
./launch-nextcloud.sh
```

### Sync Issues:
```bash
# Check logs
tail -f ~/.local/share/Nextcloud/nc_sync_sync.log
```

### Remove Everything and Start Fresh:
```bash
./uninstall.sh
./setup-on-new-machine.sh
```

## 📁 File Locations:

| Item | Location |
|------|----------|
| Configuration | `~/.config/Nextcloud/nextcloud.cfg` |
| Sync logs | `~/.local/share/Nextcloud/nc_sync_sync.log` |
| Desktop entry | `~/.local/share/applications/nextcloud.desktop` |
| Auto-start | `~/.config/autostart/nextcloud.desktop` |
| Sync folder | `~/NextCloudSync` |

## 🔄 Updating to a New Version:

1. Download new AppImage
2. Replace `Nextcloud-X.X.X-x86_64.AppImage`
3. Update `APPIMAGE_VERSION` in `setup-on-new-machine.sh`
4. Restart Nextcloud:
   ```bash
   pkill -f Nextcloud
   ./launch-nextcloud.sh
   ```

## 💡 Tips:

- **Selective Sync**: After first login, you can choose which folders to sync
- **Bandwidth Limits**: Configure in Settings → Network
- **Ignored Files**: Edit `~/.config/Nextcloud/sync-exclude.lst`
- **Multiple Accounts**: Not recommended with this setup (designed for single account)

## 🎯 Typical Use Cases:

### Setting up on a new work machine:
```bash
# Copy folder, then:
cd /path/to/nextcloud-app
./setup-on-new-machine.sh
./launch-nextcloud.sh
# Login and select sync folder
```

### Setting up on a family member's machine:
```bash
# Copy folder, then:
./setup-on-new-machine.sh
./launch-nextcloud.sh
# They login with their own credentials
```

### Portable USB setup:
1. Copy this folder to USB drive
2. On any Linux machine, run from USB:
   ```bash
   /media/usb/nextcloud-app/launch-nextcloud.sh
   ```
3. No installation needed!

## 📞 Support:

- Nextcloud Documentation: https://docs.nextcloud.com/
- Desktop Client Issues: https://github.com/nextcloud/desktop/issues
- Server Admin: contact your Nextcloud administrator

## 🔒 Account Information:

- **Server**: https://nextcloud.appsparkle.org
- **Username**: Will be set during first login
- **Sync Folder**: ~/NextCloudSync

---

**Created for:** Sheldon's machine fleet
**Server:** nextcloud.appsparkle.org
**Version:** 3.17.3
**Last Updated:** November 8, 2025
