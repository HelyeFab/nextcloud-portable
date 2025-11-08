# Nextcloud Desktop Client - Multi-Machine Deployment

## 🎯 Purpose
This folder contains everything you need to deploy the Nextcloud desktop client to **all your machines** with **identical configuration**.

## 📦 What's Inside

| File | Purpose |
|------|---------|
| `Nextcloud-3.17.3-x86_64.AppImage` | The Nextcloud desktop application (185MB) |
| `launch-nextcloud.sh` | Launcher with SSL certificate fixes |
| **`setup-on-new-machine.sh`** | **⭐ Main setup script - use this!** |
| `create-portable-package.sh` | Creates a portable zip for distribution |
| `install.sh` | Legacy installer (kept for compatibility) |
| `uninstall.sh` | Removes Nextcloud from the system |
| `SETUP-GUIDE.md` | Detailed instructions and troubleshooting |
| `README.md` | Original documentation |

## 🚀 Three Ways to Deploy

### Option 1: Direct Folder Copy (Fastest)

**Best for:** Machines on the same network or with USB access

1. Copy this entire folder to the new machine:
   ```bash
   # Via USB:
   cp -r /media/usb/nextcloud-app ~/

   # Via network:
   scp -r nextcloud-app user@remote-machine:~/

   # Via shared folder:
   cp -r /mnt/shared/nextcloud-app ~/
   ```

2. On the new machine:
   ```bash
   cd ~/nextcloud-app
   chmod +x setup-on-new-machine.sh
   ./setup-on-new-machine.sh
   ```

3. Launch and login:
   ```bash
   ./launch-nextcloud.sh
   ```

### Option 2: Create Portable Package (Most Portable)

**Best for:** Distributing to multiple machines, storing on USB, sharing

1. Create the package:
   ```bash
   cd /home/sheldon/appImages/nextcloud-app
   ./create-portable-package.sh
   ```

2. This creates `nextcloud-portable-YYYYMMDD.tar.gz` (~185MB)

3. Copy to new machine and extract:
   ```bash
   tar xzf nextcloud-portable-20251108.tar.gz
   cd nextcloud-app
   ./setup-on-new-machine.sh
   ```

### Option 3: Git Repository (For Tech Users)

**Best for:** Version control, team deployment

1. Initialize git repo (first time):
   ```bash
   cd /home/sheldon/appImages/nextcloud-app
   git init
   git add *.sh *.md
   git commit -m "Nextcloud portable setup"
   # Note: Don't commit the AppImage (too large)
   ```

2. Clone on new machines and download AppImage separately

## ⚙️ What Gets Configured

The `setup-on-new-machine.sh` script automatically configures:

### 1. Sync Folder
```
Location: ~/NextCloudSync
Purpose: Where all your Nextcloud files sync
```

### 2. Server Connection
```
URL: https://nextcloud.appsparkle.org
Auth: OAuth2 (webflow)
SSL: Automatically handled
```

### 3. Desktop Integration
```
✓ Application launcher (search for "Nextcloud")
✓ Auto-start on login
✓ System tray icon
✓ File manager integration
```

### 4. Notifications
```
✓ Chat notifications enabled
✓ Call notifications enabled
✓ Server notifications enabled
✓ Desktop notifications
```

### 5. Performance
```
✓ Bandwidth: Unlimited (configurable after setup)
✓ VFS: Disabled (all files downloaded)
✓ Large folder warning: 500MB
```

## 📋 Machine Checklist

Use this checklist when setting up on each machine:

### Machine Setup Log

| Machine Name | Date Setup | User | Status | Notes |
|--------------|-----------|------|--------|-------|
| sheldon (main) | Nov 8, 2025 | Helye | ✅ Active | Primary server |
| | | | | |
| | | | | |
| | | | | |

### Setup Steps (for each machine):

- [ ] Copy nextcloud-app folder
- [ ] Run `setup-on-new-machine.sh`
- [ ] Launch Nextcloud
- [ ] Login with user credentials
- [ ] Verify sync folder: ~/NextCloudSync
- [ ] Wait for initial sync to complete
- [ ] Test file upload/download
- [ ] Confirm auto-start works after reboot

## 🔧 Customization

### Change Sync Folder Location

Edit `setup-on-new-machine.sh` line 13:
```bash
SYNC_FOLDER="$HOME/NextCloudSync"
```

Change to:
```bash
SYNC_FOLDER="/path/to/your/folder"
```

### Change Server URL

Edit `setup-on-new-machine.sh` line 12:
```bash
NEXTCLOUD_SERVER="https://nextcloud.appsparkle.org"
```

### Disable Auto-Start

After setup, remove:
```bash
rm ~/.config/autostart/nextcloud.desktop
```

## 🎓 Training New Users

### Quick Training Script

```bash
# Show them the basics
echo "1. Your files sync to: ~/NextCloudSync"
echo "2. Nextcloud icon appears in system tray (top/bottom panel)"
echo "3. Right-click files → 'Share with Nextcloud' for sharing"
echo "4. Green checkmark = synced, blue arrows = syncing"
```

### Common User Questions

**Q: Where are my files?**
A: `~/NextCloudSync` (or `$HOME/NextCloudSync`)

**Q: How do I upload files?**
A: Just copy files to ~/NextCloudSync folder, they sync automatically

**Q: Can I access files on my phone?**
A: Yes! Install Nextcloud mobile app and login

**Q: What if I delete a file by accident?**
A: Go to Nextcloud web → Deleted files → Restore

## 📊 Monitoring Deployed Machines

### Check Sync Status
```bash
# View sync log
tail -f ~/.local/share/Nextcloud/nc_sync_sync.log

# Check running status
ps aux | grep Nextcloud

# Restart sync
pkill -f Nextcloud
./launch-nextcloud.sh
```

### Check Disk Usage
```bash
du -sh ~/NextCloudSync
```

## 🔐 Security Considerations

1. **Credentials**: Each user logs in with their own account
2. **SSL**: Automatic certificate validation
3. **Encryption**: Data encrypted in transit (HTTPS)
4. **2FA**: Supported if enabled on server
5. **Token Storage**: Encrypted in system keyring

## 🐛 Common Issues & Solutions

### Issue: "SSL Certificate Error"
**Solution:** Already fixed in `launch-nextcloud.sh`

### Issue: "Cannot connect to server"
**Solution:**
```bash
ping nextcloud.appsparkle.org
# Check if server is accessible
```

### Issue: "Sync conflicts"
**Solution:** Manual resolution in Nextcloud web interface

### Issue: "Takes too long to sync"
**Solution:**
```bash
# Enable selective sync
# Open Nextcloud → Settings → Sync → Choose folders
```

## 📞 Support Resources

- **Setup Guide**: SETUP-GUIDE.md (this folder)
- **Nextcloud Docs**: https://docs.nextcloud.com/
- **Desktop Client**: https://github.com/nextcloud/desktop
- **Server Admin**: Your Nextcloud administrator

## 🎯 Deployment Scenarios

### Scenario 1: Home Office Setup
```bash
# Copy to work machine
scp -r nextcloud-app work-machine:~/
ssh work-machine
cd ~/nextcloud-app && ./setup-on-new-machine.sh
```

### Scenario 2: Family Member's Computer
```bash
# Copy folder, let them run:
./setup-on-new-machine.sh
./launch-nextcloud.sh
# They login with their account
```

### Scenario 3: Fresh Install After OS Reinstall
```bash
# Restore from backup USB
cp -r /media/usb/nextcloud-app ~/
cd ~/nextcloud-app && ./setup-on-new-machine.sh
# Login again - sync resumes automatically
```

## ✅ Success Criteria

A successful deployment has:

- ✅ Nextcloud icon in system tray
- ✅ Sync folder exists and populates with files
- ✅ Auto-starts on login
- ✅ No SSL certificate errors
- ✅ Files sync bidirectionally
- ✅ Notifications appear for changes

---

**Version:** 1.0
**Created:** November 8, 2025
**For:** Multi-machine Nextcloud deployment
**Server:** https://nextcloud.appsparkle.org
