# ghostty-shader-lab

Custom GLSL background shaders for [Ghostty](https://ghostty.org/).

> **Special Thanks**: This repository is heavily inspired by [**mariuszostrowski/rain**](https://github.com/mariuszostrowski/rain) — a gorgeous native macOS Metal screen saver.

## Previews

## Cosmic Nebula

[![Cosmic Nebula](assets/cosmic_nebula.png)](assets/cosmic_nebula.mp4)

```ini
custom-shader = /path/to/ghostty-shader-lab/shaders/cosmic_nebula.glsl
custom-shader-animation = always
```

## Gargantua
https://github.com/user-attachments/assets/7e598386-baf8-4d7e-911d-96df9f639302

```ini
custom-shader = /path/to/ghostty-shader-lab/shaders/gargantua.glsl
custom-shader-animation = always
```

## Neon
https://github.com/user-attachments/assets/23a53256-99e5-4bac-97db-5bf5332c848c

```ini
custom-shader = /path/to/ghostty-shader-lab/shaders/neon_clock_lq_live.glsl
custom-shader-animation = always
```

## Live Neon Clock Sync (macOS)

Because Ghostty does not expose local wall-clock time via `iDate`, the scripts under `scripts/` update `CLOCK_LIVE_HOUR` / `CLOCK_LIVE_MIN` every minute and generate `shaders/neon_clock_hq_live.glsl` and `shaders/neon_clock_lq_live.glsl`.

```bash
# Install & start the per-minute LaunchAgent (com.local.ghostty-neon-clock)
./scripts/install-neon-clock-agent.sh

# Uninstall the LaunchAgent
./scripts/install-neon-clock-agent.sh --uninstall

# Run sync manually once
./scripts/sync-neon-clock.sh
```

## Custom Cosmic Nebula Text & Font (macOS)

Bakes any macOS font (or `.ttf`/`.otf`) into a 3D SDF emblem and reloads Ghostty.

```bash
# Change text and font
./scripts/set-cosmic-nebula-text.sh "YATTEIKI" --font "Futura-Bold"

# List installed fonts
./scripts/set-cosmic-nebula-text.sh --list-fonts Futura
```
