#!/usr/bin/env python3
"""Generate assets/themes.svg: a status-bar mockup for each theme palette.

Reads themes/*.theme (shell VAR="value" files) straight from the repo so the
preview always matches the real palettes. Re-run after editing any palette:

    python3 scripts/gen-theme-preview.py
"""
import os
import re

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
THEMES_DIR = os.path.join(ROOT, "themes")
OUT = os.path.join(ROOT, "assets", "themes.svg")

# (key, label) for the themes to showcase, in display order.
SHOW = [
    ("catppuccin-mocha", "Catppuccin Mocha"),
    ("tokyonight", "Tokyo Night"),
    ("dracula", "Dracula"),
    ("gruvbox", "Gruvbox"),
    ("nord", "Nord"),
    ("rosepine", "Rosé Pine"),
    ("kanagawa", "Kanagawa"),
    ("onedark", "One Dark"),
]

DEFAULTS = {
    "BG0": "#1a1b26", "BG1": "#24283b", "BG2": "#16161e",
    "FG0": "#c0caf5", "FG1": "#a9b1d6", "FG2": "#565f89",
    "ACCENT": "#7aa2f7", "GREEN": "#9ece6a", "YELLOW": "#e0af68",
    "RED": "#f7768e", "PURPLE": "#bb9af7", "CYAN": "#7dcfff",
    "ORANGE": "#ff9e64", "SELECT": "#2d3f5e",
}


def load_theme(key):
    pal = dict(DEFAULTS)
    path = os.path.join(THEMES_DIR, key + ".theme")
    with open(path) as fh:
        for m in re.finditer(r'(\w+)="([^"]*)"', fh.read()):
            pal[m.group(1)] = m.group(2)
    return pal


def esc(s):
    return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")


def pill(x, y, h, text, bg, fg, bold=False):
    """A rounded pill with centered-left text. Returns (svg, width)."""
    w = 10 + 8.0 * len(text)
    weight = ' font-weight="bold"' if bold else ""
    svg = (
        f'<rect x="{x:.0f}" y="{y:.0f}" width="{w:.0f}" height="{h}" rx="{h/2:.0f}" fill="{bg}"/>'
        f'<text x="{x+8:.0f}" y="{y+h/2+4:.0f}" font-family="monospace" font-size="12"{weight} fill="{fg}">{esc(text)}</text>'
    )
    return svg, w


def render_row(key, label, y):
    p = load_theme(key)
    parts = []
    bar_x, bar_h = 190, 26
    bar_w = 520
    # status bar background
    parts.append(f'<rect x="{bar_x}" y="{y}" width="{bar_w}" height="{bar_h}" rx="7" fill="{p["BG0"]}"/>')
    x = bar_x + 8
    # session pill
    svg, w = pill(x, y + 4, 18, " ◆ dev ", p["ACCENT"], p["BG0"], bold=True)
    parts.append(svg); x += w + 6
    # inactive window tab
    svg, w = pill(x, y + 4, 18, " 1 shell ", p["BG1"], p["FG1"])
    parts.append(svg); x += w + 6
    # active window tab
    svg, w = pill(x, y + 4, 18, " 2 nvim ", p["ACCENT"], p["BG0"], bold=True)
    parts.append(svg)
    # right-side widgets
    right = f" cpu 12%  mem 48%  12:34 "
    rw = 8.0 * len(right)
    parts.append(
        f'<text x="{bar_x+bar_w-rw-6:.0f}" y="{y+bar_h/2+4:.0f}" font-family="monospace" '
        f'font-size="12" fill="{p["FG1"]}">{esc(right)}</text>'
    )
    # label
    parts.append(
        f'<text x="0" y="{y+bar_h/2+4:.0f}" font-family="monospace" font-size="13" '
        f'font-weight="bold" fill="#c9d1d9">{esc(label)}</text>'
    )
    return "\n".join(parts)


def main():
    rows = []
    y = 16
    step = 44
    for key, label in SHOW:
        rows.append(render_row(key, label, y))
        y += step
    height = y + 8
    svg = f"""<svg xmlns="http://www.w3.org/2000/svg" width="730" height="{height}" viewBox="0 0 730 {height}">
<rect width="730" height="{height}" fill="#0d1117"/>
{chr(10).join(rows)}
</svg>
"""
    with open(OUT, "w") as fh:
        fh.write(svg)
    print(f"wrote {OUT}")


if __name__ == "__main__":
    main()
