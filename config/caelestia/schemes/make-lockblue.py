#!/usr/bin/env python3
"""Generate the 'lockblue' Caelestia scheme from the lock screen palette."""
from pathlib import Path

BASE = "101725"     # background
BRIGHT = "204A87"   # Bright Blue (accent)
PASTEL = "D4E4F7"   # Pastel Blue (text)
SLATE = "4A5A7B"    # Soft Slate (secondary)


def rgb(h):
    return [int(h[i:i + 2], 16) for i in (0, 2, 4)]


def hexc(c):
    return "".join(f"{max(0, min(255, round(v))):02x}" for v in c)


def mix(a, b, t):
    a, b = rgb(a), rgb(b)
    return hexc([a[i] + (b[i] - a[i]) * t for i in range(3)])


def shade(a, t):  # t<0 darker, t>0 lighter
    return mix(a, "000000", -t) if t < 0 else mix(a, "ffffff", t)


surf = lambda t: mix(BASE, PASTEL, t)
primary = mix(BRIGHT, PASTEL, 0.6)
secondary = mix(SLATE, PASTEL, 0.55)
tertiary = "c9b6f2"  # soft violet for variety
c = {
    "primary_paletteKeyColor": BRIGHT,
    "secondary_paletteKeyColor": SLATE,
    "tertiary_paletteKeyColor": "7b68b5",
    "neutral_paletteKeyColor": mix(BASE, PASTEL, 0.45),
    "neutral_variant_paletteKeyColor": mix(SLATE, PASTEL, 0.3),
    "background": BASE, "onBackground": PASTEL,
    "surface": BASE, "surfaceDim": BASE, "surfaceBright": surf(0.2),
    "surfaceContainerLowest": shade(BASE, -0.3), "surfaceContainerLow": surf(0.035),
    "surfaceContainer": surf(0.06), "surfaceContainerHigh": surf(0.1),
    "surfaceContainerHighest": surf(0.145),
    "onSurface": PASTEL, "surfaceVariant": mix(BASE, SLATE, 0.55),
    "onSurfaceVariant": mix(PASTEL, SLATE, 0.25),
    "inverseSurface": PASTEL, "inverseOnSurface": surf(0.12),
    "outline": mix(SLATE, PASTEL, 0.35), "outlineVariant": mix(BASE, SLATE, 0.6),
    "shadow": "000000", "scrim": "000000", "surfaceTint": primary,
    "primary": primary, "onPrimary": shade(BRIGHT, -0.45),
    "primaryContainer": BRIGHT, "onPrimaryContainer": PASTEL, "inversePrimary": BRIGHT,
    "secondary": secondary, "onSecondary": shade(SLATE, -0.55),
    "secondaryContainer": SLATE, "onSecondaryContainer": PASTEL,
    "tertiary": tertiary, "onTertiary": "2e2350",
    "tertiaryContainer": "5a4a8a", "onTertiaryContainer": "ece4ff",
    "error": "ffb4ab", "onError": "690005", "errorContainer": "93000a", "onErrorContainer": "ffdad6",
    "primaryFixed": PASTEL, "primaryFixedDim": primary,
    "onPrimaryFixed": shade(BRIGHT, -0.6), "onPrimaryFixedVariant": BRIGHT,
    "secondaryFixed": mix(PASTEL, SLATE, 0.1), "secondaryFixedDim": secondary,
    "onSecondaryFixed": shade(SLATE, -0.65), "onSecondaryFixedVariant": SLATE,
    "tertiaryFixed": "ece4ff", "tertiaryFixedDim": tertiary,
    "onTertiaryFixed": "1e1540", "onTertiaryFixedVariant": "5a4a8a",
    "success": "B5CCBA", "onSuccess": "213528", "successContainer": "374B3E", "onSuccessContainer": "D1E9D6",
}

# Terminal palette (blue-leaning)
term = ["2a3245", "e5788a", "8fd1b0", "e9d49a", "7fa7e0", "b9a2e8", "86c8e0", "c4d2e6"]
for i, h in enumerate(term):
    c[f"term{i}"] = h
    c[f"term{i + 8}"] = shade(h, 0.25) if i else "4a5a7b"
c["term15"] = "ffffff"

# Catppuccin-style names (used by some templates)
cat = {
    "rosewater": "f2e4ee", "flamingo": "e9cfe0", "pink": "e6c3f0", "mauve": tertiary,
    "red": "e5788a", "maroon": "e098a8", "peach": "eab89a", "yellow": "e9d49a",
    "green": "8fd1b0", "teal": "8ad0cc", "sky": "86c8e0", "sapphire": "7fb6e6",
    "blue": "7fa7e0", "lavender": primary,
}
c.update(cat)
c.update({
    "text": PASTEL, "subtext1": mix(PASTEL, SLATE, 0.2), "subtext0": mix(PASTEL, SLATE, 0.4),
    "overlay2": mix(SLATE, PASTEL, 0.3), "overlay1": mix(SLATE, PASTEL, 0.15), "overlay0": SLATE,
    "surface2": surf(0.2), "surface1": surf(0.14), "surface0": surf(0.08),
    "base": BASE, "mantle": shade(BASE, -0.15), "crust": shade(BASE, -0.3),
})
# KDE colours
for k, v in {"klink": "7fa7e0", "kvisited": tertiary, "knegative": "e5788a",
             "kneutral": "e9d49a", "kpositive": "8fd1b0"}.items():
    c[k] = v
    c[k + "Selection"] = v

out = Path(__file__).parent / "lockblue/default/dark.txt"
out.write_text("".join(f"{k} {v}\n" for k, v in c.items()))
print(f"wrote {len(c)} colours to {out}")
