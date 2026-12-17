#!/usr/bin/env python3
"""Generate a SilentSDDM config (caelestia.conf) matching the caelestia lock screen.

Reads the current scheme + wallpaper from ~/.local/state/caelestia and writes
the config and background into the given output directory (default: ./out).
Install with sddm-install.sh (needs root).
"""
import json
import shutil
import sys
from pathlib import Path

state = Path.home() / ".local/state/caelestia"
out = Path(sys.argv[1] if len(sys.argv) > 1 else "out")
out.mkdir(parents=True, exist_ok=True)

c = json.loads((state / "scheme.json").read_text())["colours"]
# Login wallpaper: fixed image. To follow the desktop wallpaper instead, use:
#   Path((state / "wallpaper/path.txt").read_text().strip())
wall = Path("/home/paipu/DATA-1/Linux/Storage/ruri-login-wall.png")
BG = "caelestia-bg" + wall.suffix.lower()
shutil.copyfile(wall, out / BG)


def col(k):
    return f'"#{c[k]}"'


FONT = "Rubik"

conf = f"""[General]
scale = 2
enable-animations = true
animated-background-placeholder = ""
background-fill-mode = "fill"

[LockScreen]
display = true
background = "{BG}"
use-background-color = false
blur = 64
brightness = -0.1
saturation = 0.0

[LockScreen.Clock]
display = true
position = "center"
align = "center"
format = "hh:mm"
font-family = "{FONT}"
font-size = 96
font-weight = 600
color = {col("primary")}

[LockScreen.Date]
display = true
format = "dddd • d MMM"
locale = "en_US"
font-family = "{FONT}"
font-size = 16
font-weight = 600
color = {col("onSurface")}
margin-top = 0

[LockScreen.Message]
display = true
position = "bottom-center"
align = "center"
text = "Press any key"
font-family = "{FONT}"
font-size = 12
font-weight = 400
display-icon = true
icon = "enter.svg"
icon-size = 16
color = {col("onSurfaceVariant")}
paint-icon = true
spacing = 0

[LoginScreen]
background = "{BG}"
use-background-color = false
blur = 64
brightness = -0.1
saturation = 0.0

[LoginScreen.LoginArea]
position = "center"
margin = -1

[LoginScreen.LoginArea.Card]
display = true
background-color = {col("surface")}
background-opacity = 0.92
border-radius = 28
padding-x = 36
padding-y = 30
min-width = 330
border-size = 1
border-color = {col("outlineVariant")}
shadow-color = {col("shadow")}

[LoginScreen.LoginArea.Avatar]
shape = "circle"
border-radius = 35
active-size = 120
inactive-size = 80
inactive-opacity = 0.5
active-border-size = 3
inactive-border-size = 0
active-border-color = {col("primary")}
inactive-border-color = {col("outlineVariant")}

[LoginScreen.LoginArea.Username]
font-family = "{FONT}"
font-size = 16
font-weight = 700
color = {col("onSurface")}
margin = 14

[LoginScreen.LoginArea.PasswordInput]
width = 240
height = 36
display-icon = true
font-family = "{FONT}"
font-size = 12
icon = "password.svg"
icon-size = 16
content-color = {col("onSurface")}
background-color = {col("surfaceContainerHighest")}
background-opacity = 1.0
border-size = 1
border-color = {col("outlineVariant")}
border-radius-left = 18
border-radius-right = 18
margin-top = 14
masked-character = "●"

[LoginScreen.LoginArea.LoginButton]
background-color = {col("primaryContainer")}
background-opacity = 1.0
active-background-color = {col("primary")}
active-background-opacity = 1.0
icon = "arrow-right.svg"
icon-size = 18
content-color = {col("onPrimaryContainer")}
active-content-color = {col("onPrimary")}
border-size = 0
border-color = {col("primary")}
border-radius-left = 18
border-radius-right = 18
margin-left = 6
show-text-if-no-password = false
hide-if-not-needed = false
font-family = "{FONT}"
font-size = 12
font-weight = 600

[LoginScreen.LoginArea.Spinner]
display-text = true
text = "Logging in"
font-family = "{FONT}"
font-weight = 600
font-size = 14
icon-size = 30
icon = "spinner.svg"
color = {col("primary")}
spacing = 5

[LoginScreen.LoginArea.WarningMessage]
font-family = "{FONT}"
font-size = 11
font-weight = 400
normal-color = {col("onSurfaceVariant")}
warning-color = {col("tertiary")}
error-color = {col("error")}
margin-top = 12

[LoginScreen.MenuArea.Buttons]
margin-top = 40
margin-right = 40
margin-bottom = 40
margin-left = 40
size = 34
border-radius = 17
spacing = 10
font-family = "{FONT}"

[LoginScreen.MenuArea.Popups]
max-height = 300
item-height = 32
item-spacing = 2
padding = 6
display-scrollbar = true
margin = 6
background-color = {col("surface")}
background-opacity = 0.95
active-option-background-color = {col("secondaryContainer")}
active-option-background-opacity = 1.0
content-color = {col("onSurface")}
active-content-color = {col("onSecondaryContainer")}
font-family = "{FONT}"
border-size = 1
border-color = {col("outlineVariant")}
font-size = 11
icon-size = 16

[LoginScreen.MenuArea.Session]
display = true
position = "bottom-left"
index = 0
popup-direction = "up"
popup-align = "center"
display-session-name = true
button-width = 200
popup-width = 200
background-color = {col("surfaceContainer")}
background-opacity = 0.6
active-background-opacity = 1.0
content-color = {col("onSurface")}
active-content-color = {col("onSurface")}
border-size = 0
font-size = 10
icon-size = 16

[LoginScreen.MenuArea.Layout]
display = true
position = "bottom-right"
index = 0
popup-direction = "up"
popup-align = "center"
popup-width = 180
display-layout-name = true
background-color = {col("surfaceContainer")}
background-opacity = 0.6
active-background-opacity = 1.0
content-color = {col("onSurface")}
active-content-color = {col("onSurface")}
border-size = 0
font-size = 10
icon = "language.svg"
icon-size = 16

[LoginScreen.MenuArea.Keyboard]
display = true
position = "bottom-right"
index = 0
background-color = {col("surfaceContainer")}
background-opacity = 0.6
active-background-opacity = 1.0
content-color = {col("onSurface")}
active-content-color = {col("onSurface")}
border-size = 0
icon = "keyboard.svg"
icon-size = 16

[LoginScreen.MenuArea.Power]
display = true
position = "bottom-right"
index = 0
popup-direction = "up"
popup-align = "center"
popup-width = 100
background-color = {col("surfaceContainer")}
background-opacity = 0.6
active-background-opacity = 1.0
content-color = {col("onSurface")}
active-content-color = {col("onSurface")}
border-size = 0
icon = "power.svg"
icon-size = 16

[LoginScreen.VirtualKeyboard]
scale = 1.0
position = "login"
start-hidden = true
background-color = {col("surface")}
background-opacity = 0.9
key-content-color = {col("onSurface")}
key-color = {col("surfaceContainerHigh")}
key-opacity = 1.0
key-active-background-color = {col("primaryContainer")}
key-active-opacity = 1.0
selection-background-color = {col("secondaryContainer")}
selection-content-color = {col("onSecondaryContainer")}
primary-color = {col("primary")}
border-size = 0
border-color = {col("outlineVariant")}

[Tooltips]
enable = true
font-family = "{FONT}"
font-size = 11
content-color = {col("onSurface")}
background-color = {col("surfaceContainer")}
background-opacity = 0.9
border-radius = 8
disable-user = false
disable-login-button = false
"""

(out / "caelestia.conf").write_text(conf)
print(f"wrote {out}/caelestia.conf and {BG} (scheme from scheme.json, wallpaper {wall})")
