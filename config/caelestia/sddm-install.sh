#!/usr/bin/env bash
# Install the caelestia-matching SilentSDDM config. Run as your user; it uses sudo for the copy.
set -euo pipefail
T=/usr/share/sddm/themes/SilentSDDM
tmp=$(mktemp -d)
python3 -I "$(dirname "$(readlink -f "$0")")/sddm-sync.py" "$tmp"
sudo install -Dm644 "$tmp/caelestia.conf" "$T/configs/caelestia.conf"
for bg in "$tmp"/caelestia-bg.*; do sudo install -Dm644 "$bg" "$T/backgrounds/$(basename "$bg")"; done
# point the theme at the new config (keep a backup of metadata once)
[ -f "$T/metadata.desktop.orig" ] || sudo cp "$T/metadata.desktop" "$T/metadata.desktop.orig"
sudo sed -i 's|^ConfigFile=.*|ConfigFile=configs/caelestia.conf|' "$T/metadata.desktop"
# patched theme QML (animated password dots + login card); originals saved once as *.orig
here=$(dirname "$(readlink -f "$0")")/sddm
for f in Input.qml Config.qml LoginScreen.qml; do
  [ -f "$T/components/$f.orig" ] || sudo cp "$T/components/$f" "$T/components/$f.orig"
  sudo install -Dm644 "$here/$f" "$T/components/$f"
done
rm -rf "$tmp"
echo "Done. Preview with: sddm-greeter-qt6 --test-mode --theme $T"
