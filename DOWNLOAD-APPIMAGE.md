# Downloading the Nextcloud AppImage

The Nextcloud AppImage is **not included** in this repository because it's 185MB and exceeds GitHub's file size limit.

## Download Instructions

### Option 1: Direct Download (Recommended)

Download the latest Nextcloud desktop client AppImage:

```bash
cd /path/to/nextcloud-app
wget https://download.nextcloud.com/desktop/releases/Linux/Nextcloud-3.17.3-x86_64.AppImage
chmod +x Nextcloud-3.17.3-x86_64.AppImage
```

### Option 2: Latest Version

To get the absolute latest version:

```bash
cd /path/to/nextcloud-app
wget $(curl -s https://api.github.com/repos/nextcloud/desktop/releases/latest | grep "browser_download_url.*AppImage" | cut -d '"' -f 4)
chmod +x Nextcloud-*.AppImage
```

### Option 3: From Nextcloud Website

Visit: https://nextcloud.com/install/#install-clients

Click "Download for Linux" → Select "AppImage"

## After Download

Once you have the AppImage:

1. Place it in this folder (`nextcloud-app/`)
2. Make it executable: `chmod +x Nextcloud-*.AppImage`
3. Update `setup-on-new-machine.sh` if the version changed (line 15)
4. Run setup: `./setup-on-new-machine.sh`

## Verify Download

Check the file size - it should be around 185MB:

```bash
ls -lh Nextcloud-*.AppImage
```

## Current Version

This setup was tested with: **Nextcloud 3.17.3**

Direct link: https://download.nextcloud.com/desktop/releases/Linux/Nextcloud-3.17.3-x86_64.AppImage
