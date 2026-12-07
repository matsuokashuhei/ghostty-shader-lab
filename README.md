# ghostty-shader-lab

Custom GLSL background shaders for [Ghostty](https://ghostty.org/).

## Shader animation

The examples use `custom-shader-animation = true`, Ghostty’s default. The background animates smoothly between keystrokes and while you pause to read. Switching focus to another app or terminal pane stops the continuous redraws in the pane you left.

| `custom-shader-animation` | When Ghostty redraws the shader |
| --- | --- |
| `true` | Continuously while the terminal pane has focus, even when it is waiting for input. |
| `false` | Only when the terminal display updates, such as when you type or a command prints output. This reduces idle GPU use, but the animation can appear choppy between updates. |
| `always` | Continuously, even after the terminal pane loses focus. Animated backgrounds can keep using the GPU while you work in another app. |

[Ghostty configuration reference](https://ghostty.org/docs/config/reference#custom-shader-animation)

## Shaders

### Gargantua
https://github.com/user-attachments/assets/7e598386-baf8-4d7e-911d-96df9f639302

```ini
custom-shader = /path/to/ghostty-shader-lab/shaders/gargantua.glsl
custom-shader-animation = true
```

### Cosmic Nebula

https://github.com/user-attachments/assets/bf5e90b6-0429-4f04-9788-98df48cf9ea1

```ini
custom-shader = /path/to/ghostty-shader-lab/shaders/cosmic_nebula.glsl
custom-shader-animation = true
```

#### Custom Cosmic Nebula Text & Font

Bakes any macOS font (or `.ttf`/`.otf`) into a 3D SDF emblem and reloads Ghostty.

```bash
# Change text and font
./scripts/set-cosmic-nebula-text.sh "YATTEIKI" --font "Futura-Bold"
```

### Neon
> **Special Thanks**: This repository is heavily inspired by [**mariuszostrowski/rain**](https://github.com/mariuszostrowski/rain) — a gorgeous native macOS Metal screen saver.

https://github.com/user-attachments/assets/23a53256-99e5-4bac-97db-5bf5332c848c

```ini
custom-shader = /path/to/ghostty-shader-lab/shaders/neon_clock_lq_live.glsl
custom-shader-animation = true
```

Because Ghostty does not expose local wall-clock time via `iDate`, the scripts under `scripts/` update `CLOCK_LIVE_HOUR` / `CLOCK_LIVE_MIN` every minute and generate `shaders/neon_clock_hq_live.glsl` and `shaders/neon_clock_lq_live.glsl`.

```bash
# Install & start the per-minute LaunchAgent (com.local.ghostty-neon-clock)
./scripts/install-neon-clock-agent.sh

# Uninstall the LaunchAgent
./scripts/install-neon-clock-agent.sh --uninstall

# Run sync manually once
./scripts/sync-neon-clock.sh
```

