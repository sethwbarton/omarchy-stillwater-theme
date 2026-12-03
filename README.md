# Stillwater

A calm, dark [Omarchy](https://omarchy.org/) theme in blue-hour slate and warm
ivory, with eight cinematic landscape wallpapers graded to match.

![Stillwater desktop preview](preview.png)

## Install

```sh
omarchy theme install https://github.com/sethwbarton/omarchy-stillwater-theme.git
```

This installs and applies Stillwater. Omarchy's installer replaces any existing
theme directory with the same name, so back up local Stillwater edits first.

Switch back to it later with `omarchy theme set Stillwater`, and cycle the
wallpapers with `omarchy theme bg next`.

## What's included

- **Palette.** A slate-charcoal base, ivory text, and muted natural accents:
  clay, sand, wheat, sage, sea glass, slate, and heather. Body text has 11:1
  contrast against the background, and every accent at least 5:1.
- **Gradient borders.** The active window gets a slate-to-cream border, which
  the Omarchy shell reuses for notifications, popups, and the lock screen.
- **Eight wallpapers** at 5160 × 2160 (21:9). They fill ultrawide displays and
  crop cleanly to 16:9 4K. They range from bright Himalayan haze to a moonlit
  fjord.
- **App theming.** Terminals, btop, Neovim, OpenCode, and Omarchy's other themed
  apps follow the palette. Brave and other Chromium browsers get a slate tint,
  and icons use Yaru blue.
- **Boot unlock screen.** A slate-to-cream Omarchy wordmark for the disk unlock
  screen. Pick it with `omarchy plymouth switcher`.
- **RGB lighting.** `keyboard.rgb` holds a deeper slate (`#4c6c94`) for LED
  hardware. LEDs show colours without a display's gamma, so the pale on-screen
  accent would glow almost white; this value keeps the same slate blue.

### Shadows and rounded corners

`hyprland.lua` adds soft window shadows and 6 px rounded corners. Omarchy does
not load Lua from themes installed with `omarchy theme install`, and it says so
during the install. A git install still gets the gradient borders, which come
from `colors.toml`. For the shadows and corners, copy the `decoration` block from
`hyprland.lua` into `~/.config/hypr/looknfeel.lua`.

## Wallpapers

![The eight Stillwater wallpapers](assets/wallpapers.jpg)

| File | Scene |
| --- | --- |
| `01-himalayan-haze` | Layered ridges of the Shivalik Himalayas |
| `02-altaussee-fog` | A lone tree as fog lifts off Lake Altaussee |
| `03-burabay-winter` | A snow-covered granite peak in Burabay |
| `04-maligne-dawn` | Morning mist on Maligne Lake |
| `05-reed-island` | Reeds and bare trees on a still Frisian lake |
| `06-shuswap-storm` | A winter storm over Shuswap Lake |
| `07-himalayan-sunset` | Evening light breaking over the Himalayas |
| `08-brofjorden-moon` | A half moon over Brofjorden |

All eight are Wikimedia Commons Featured Pictures, cropped and colour graded for
this theme. Photographers, sources, and licenses are listed in
[`backgrounds/CREDITS.md`](backgrounds/CREDITS.md).

## Optional OpenCode V2 reload fix

Some Omarchy versions reload processes named `opencode`, while OpenCode V2
can run as `opencode.exe`. If running OpenCode windows do not update on theme
changes, install the included user-level hook from a clone of this repository:

```sh
omarchy hook install theme-set ./extras/reload-opencode-v2
```

The hook uses Python 3 and only signals your own `opencode.exe` clients that
explicitly handle the reload signal. It skips the background service and
does not restart sessions. It is optional and is not automatically installed
by the theme installer.
