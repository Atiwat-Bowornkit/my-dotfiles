-- User Hyprland overrides (canonical config — hypr-user.conf is legacy, not loaded)
hl.on("hyprland.start", function()
    -- GTK / cursor theme
    hl.exec_cmd("gsettings set org.gnome.desktop.interface gtk-theme 'Orchis-Dark'")
    hl.exec_cmd("gsettings set org.gnome.desktop.interface icon-theme 'Tela'")
    hl.exec_cmd("gsettings set org.gnome.desktop.interface cursor-theme 'Bibata-Modern-Classic'")

    -- Window resizer daemon (PiP, Bitwarden, etc.)
    hl.exec_cmd("caelestia resizer -d")
end)

hl.env("MOZ_ENABLE_WAYLAND", "1")
hl.env("WLR_BACKENDS", "drm,headless")

-- Monitor scaling
hl.monitor({
    output   = "eDP-1",
    mode     = "preferred",
    position = "auto",
    scale    = 1.5,
})

-- Lid switch: DPMS off main display (eDP-1) on lid close, DPMS on when opened
hl.bind("switch:on:Lid Switch", hl.dsp.dpms({ action = "off", monitor = "eDP-1" }), { locked = true })
hl.bind("switch:off:Lid Switch", hl.dsp.dpms({ action = "on", monitor = "eDP-1" }), { locked = true })

-- Language switching: bind by physical keycode (grave/TLDE), so it works
-- regardless of which keysym that key currently produces (grave in US,
-- underscore in Thai kedmanee — binding by keysym name would only catch one).
hl.bind("code:49", hl.dsp.exec_cmd("hyprctl switchxkblayout all next"), { locked = true })

-- Spotify rules
hl.window_rule({
    match = { class = "Spotify" },
    workspace = "special:spotify",
    float = true,
    size = "1000 700",
    center = true,
})

-- Mint app: floating, pinned overlay in the bottom-right corner
hl.window_rule({
    match   = { class = "mint-app" },
    float   = true,
    pin     = true,
    opacity = "1 override",
    move    = "(monitor_w*0.98-window_w) (monitor_h*0.97-window_h)",
})
hl.bind("SUPER + M", hl.dsp.exec_cmd("/home/paipu/Project/Mint_Project/app/scripts/mint-ctl.sh --toggle"))
