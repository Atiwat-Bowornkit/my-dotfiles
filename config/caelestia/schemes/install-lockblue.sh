#!/bin/sh
# Install the lockblue scheme into caelestia-cli and switch to it.
# Rerun this after updating caelestia-cli if the scheme disappears.
set -e
dest=/usr/lib/python3.14/site-packages/caelestia/data/schemes/lockblue
sudo mkdir -p "$dest/default"
sudo cp ~/.config/caelestia/schemes/lockblue/default/dark.txt "$dest/default/dark.txt"
caelestia scheme set -n lockblue
echo "lockblue scheme applied"
