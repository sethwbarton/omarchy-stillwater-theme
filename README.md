# Stillwater

A quiet, dark [Omarchy](https://omarchy.org/) theme: charcoal grays,
warm ivory text, and muted slate-blue accents.

![Alpine Stillness wallpaper](backgrounds/01-alpine-stillness.jpg)

## Install

```sh
omarchy theme install https://github.com/sethwbarton/omarchy-stillwater-theme.git
```

This installs and applies Stillwater. Omarchy's installer replaces any existing
theme directory with the same name; back up local Stillwater edits first.

To select it later:

```sh
omarchy theme set Stillwater
```

Cycle between the alpine lake and open-water wallpapers:

```sh
omarchy theme bg next
```

## App integration

The theme supplies `colors.toml`. Current Omarchy generates matching terminal,
editor, shell, and other supported app configurations from this palette.
Its browser integration applies the charcoal `#202326` color to Brave and
other supported Chromium browsers. Websites retain their own styling.

In OpenCode V2, choose the **system** theme to follow the terminal palette.

### Optional OpenCode V2 reload fix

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

## Wallpapers

Two 3840 × 2560 photographs downloaded from Unsplash, locally graded with
reduced saturation, softened highlights, and a subtle charcoal/slate cast.

- **Alpine Stillness** — mountain lake and mist.
- **Open Water** — quiet waves beneath an open sky.

Original image URLs and modification notes are in
[`backgrounds/sources.txt`](backgrounds/sources.txt).
The photographs are subject to the [Unsplash License](https://unsplash.com/license);
they are not original photographs by this repository's author.
