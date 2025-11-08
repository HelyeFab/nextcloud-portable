#!/bin/bash
# Nextcloud AppImage Launcher with SSL Fix
# This script resolves SSL certificate issues common with Nextcloud AppImages

# Set SSL environment variables to use system certificates
export SSL_CERT_FILE=/etc/ssl/certs/ca-certificates.crt
export SSL_CERT_DIR=/etc/ssl/certs
export QT_TLS_USE_SYSTEM_CERTIFICATES=1

# Kill any existing instances more thoroughly
pkill -f Nextcloud 2>/dev/null
killall -9 nextcloud 2>/dev/null
killall -9 Nextcloud 2>/dev/null

# Remove any socket files and shared memory
rm -f /run/user/$(id -u)/nextcloud* 2>/dev/null
rm -f ~/.cache/Nextcloud/*.lock 2>/dev/null

# Clean shared memory segments
ipcs -m | awk '/nextcloud|Nextcloud/ {print $2}' | xargs -r ipcrm -m 2>/dev/null
rm -f /dev/shm/*nextcloud* /dev/shm/*Nextcloud* 2>/dev/null

sleep 2

# Get the directory where this script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
APPIMAGE_PATH="$SCRIPT_DIR/Nextcloud-3.17.3-x86_64.AppImage"

# Check if AppImage exists
if [[ ! -f "$APPIMAGE_PATH" ]]; then
    echo "Error: Nextcloud AppImage not found at $APPIMAGE_PATH"
    echo "Please ensure the AppImage is in the same directory as this script."
    exit 1
fi

# Launch Nextcloud
if [[ "$1" == "--background" ]]; then
    # Start in background for autostart
    "$APPIMAGE_PATH" --background &
else
    # Normal launch
    exec "$APPIMAGE_PATH" "$@"
fi