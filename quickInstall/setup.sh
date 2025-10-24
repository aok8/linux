#!/usr/bin/env bash
# setup.sh – Automated app install & setup for Omarchy Linux

set -e  # Exit on error

# -------- CONFIG --------
AUR_HELPER="yay"  # or paru, trizen, etc.
BOOKMARKS_JSON="$HOME/bookmarks.json"  # your exported bookmarks file

# -------- APP INSTALL --------
echo "==> Installing applications..."
$AUR_HELPER -S --noconfirm zen-browser-bin helium-browser visual-studio-code-bin bitwarden

# -------- RUN BROWSERS ONCE --------
echo "==> Launching ZenBrowser and Helium to initialize profiles..."
zen & sleep 10 && pkill zen
helium & sleep 10 && pkill helium

# -------- EXTENSION INSTALLATION --------
# ⚠️ Bitwarden extension IDs depend on browser. Adjust as needed.

BITWARDEN_ZEN="nngceckbapebfimnlniiiahkandclblb"
BITWARDEN_HELIUM="nngceckbapebfimnlniiiahkandclblb"

echo "==> Installing Bitwarden extensions..."

# ZenBrowser
ZEN_PROFILE=$(find "$HOME/.config/zen" -type d -name "Default" | head -n 1)
if [ -d "$ZEN_PROFILE" ]; then
  mkdir -p "$ZEN_PROFILE/Extensions/$BITWARDEN_ZEN"
  echo "Bitwarden extension folder created for Zen."
fi

# HeliumBrowser
HELIUM_PROFILE=$(find "$HOME/.config/helium" -type d -name "Default" | head -n 1)
if [ -d "$HELIUM_PROFILE" ]; then
  mkdir -p "$HELIUM_PROFILE/Extensions/$BITWARDEN_HELIUM"
  echo "Bitwarden extension folder created for Helium."
fi

# -------- IMPORT BOOKMARKS INTO ZEN --------
if [ -f "$BOOKMARKS_JSON" ]; then
  echo "==> Importing bookmarks into ZenBrowser..."
  cp "$BOOKMARKS_JSON" "$ZEN_PROFILE/Bookmarks"
fi

# -------- CLEANUP --------
echo "==> Setup complete! Launching browsers..."
zen &
helium &

