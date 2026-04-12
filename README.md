# VOID // Conky Theme
**AlagrApHY Studios — Zero Edition**

Futuristic minimal dark system monitor. Near-black void, single electric
cyan accent, razor-thin lines, strict monospace grid. No decoration — pure signal.

---

## Palette

| Role           | Hex       |
|----------------|-----------|
| Background     | `#03040A` |
| Accent / live  | `#00F0FF` |
| Sub-accent     | `#00A8B5` |
| Data values    | `#DCE6EB` |
| Labels         | `#3C4A52` |
| Secondary text | `#536370` |
| Graph lo       | `#071318` |
| Graph hi       | `#00F0FF` |

---

## Files

```
void-conky/
├── conkyrc
├── install.sh
├── helpers/
│   └── helpers.lua       auto-detect NIC + GPU
└── images/
    ├── accent_bar.png   (6×24)   left-edge section glow strip
    ├── chevron.png      (10×8)   decorative chevron
    ├── corner_bl.png    (18×18)  bottom-left bracket
    ├── corner_br.png    (18×18)  bottom-right bracket
    ├── corner_tl.png    (18×18)  top-left bracket
    ├── corner_tr.png    (18×18)  top-right bracket
    ├── crosshair.png    (12×12)  status indicator dot
    ├── dot.png          (4×4)    micro dot
    ├── graph_bg.png     (180×22) graph backdrop plate
    ├── header_bg.png    (700×52) title area dark plate
    ├── rule.png         (700×2)  primary cyan fade rule
    ├── scanline.png     (4×4)    CRT scanline tile
    └── thin_rule.png    (700×1)  section divider rule
```

---

## Quick Install

```bash
chmod +x install.sh
./install.sh
```

The installer copies files, patches image and helper paths, attempts to
detect your network interface and GPU type, and launches conky.

---

## Auto-Detection

### Network Interface

Detected at runtime via `helpers.lua` — reads the default route from
`ip route`. Override with the `IFACE` environment variable:

```bash
IFACE=wlan0 conky -c ~/.conkyrc
```

### GPU

- **NVIDIA** (via `nvidia-smi`): Shows name, temp, utilisation, VRAM, power
- **AMD / Intel** (via `sysfs` hwmon): Shows name, temperature
- **None detected**: Shows `N/A`

---

## Font

Theme uses **Recursive Mono Casual Static** — a variable monospace with
a subtle organic quality that reads as technical without being sterile.

```bash
# Download from https://www.recursive.design
# Extract, copy *.ttf to ~/.local/share/fonts/
fc-cache -fv
```

Fallbacks: `Hack`, `JetBrains Mono`, `Iosevka`, `monospace`

Edit the font line in `conkyrc`:
```
font = 'Hack:size=8',
```

---

## Width

Default width is **340px** — narrow and unobtrusive. To widen:
```lua
maximum_width = 420,
```
and adjust the `rule.png` / `header_bg.png` `-s` width parameters in `conky.text`.

---

## Requirements

- Conky 1.10+ (Lua config syntax)
- `ip` (from iproute2) for network detection
- `curl` for WAN IP
- `nvidia-smi` (optional, for NVIDIA GPU stats)
- Recursive Mono Casual Static font (or fallback)