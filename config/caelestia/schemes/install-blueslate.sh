#!/bin/sh
# Install the blueslate scheme into caelestia-cli.
# Rerun this after updating caelestia-cli if the scheme disappears.
set -e
dest=/usr/lib/python3.14/site-packages/caelestia/data/schemes/blueslate
sudo mkdir -p "$dest/default"
sudo cp ~/.config/caelestia/schemes/blueslate/default/dark.txt "$dest/default/dark.txt"
echo "blueslate scheme installed"
