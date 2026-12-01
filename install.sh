#!/bin/zsh
# Installs the Quick Actions into ~/Library/Services
set -e
cd "$(dirname "$0")"
mkdir -p ~/Library/Services
cp -R workflows/*.workflow ~/Library/Services/
/System/Library/CoreServices/pbs -flush 2>/dev/null || true
echo "✅ Installed: Copy Path, Copy Path for Terminal"
echo "Right-click any file/folder in Finder → Quick Actions (or Services)."
