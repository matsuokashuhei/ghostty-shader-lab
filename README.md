# ghostty-shader-lab

Custom GLSL background shaders for [Ghostty](https://ghostty.org/).

> **Special Thanks**: This repository is heavily inspired by [**mariuszostrowski/rain**](https://github.com/mariuszostrowski/rain) — a gorgeous native macOS Metal screen saver. Huge thanks to [@mariuszostrowski](https://github.com/mariuszostrowski) for the original rain-on-a-fogged-window aesthetics, drop simulation (`DropSimulation`), neon clock (`NeonClock`), and skyscrapers (`TowersWorld`) scenes that sparked this project.

## Previews

### Neon Clock (`shaders/neon_clock_lq.glsl` / `shaders/neon_clock_hq.glsl`)

Rain on a fogged window with a glowing neon clock and bokeh streetlights.
`neon_clock_lq.glsl` preserves near-identical visual quality at ~1/12 the GPU load of `neon_clock_hq.glsl`.

[![Neon Clock Ghostty preview](https://github.com/matsuokashuhei/ghostty-shader-lab/blob/main/assets/neon_clock.png?raw=true)](assets/neon_clock.mp4)

- MP4: [assets/neon_clock.mp4](assets/neon_clock.mp4)

### Rain (`shaders/rain.glsl`)

Rain bokeh and trickling water drops on a fogged window.

[![Rain Ghostty preview](https://github.com/matsuokashuhei/ghostty-shader-lab/blob/main/assets/rain.png?raw=true)](assets/rain.mp4)

- MP4: [assets/rain.mp4](assets/rain.mp4)

### Skyscrapers (`shaders/skyscrapers.glsl`)

Rainy night skyscrapers and city lights behind a fogged window.

[![Skyscrapers Ghostty preview](https://github.com/matsuokashuhei/ghostty-shader-lab/blob/main/assets/skyscrapers.png?raw=true)](assets/skyscrapers.mp4)

- MP4: [assets/skyscrapers.mp4](assets/skyscrapers.mp4)

### New York (`shaders/newyork.glsl`)

Rainy New York street perspective behind water-beaded glass.

[![New York Ghostty preview](https://github.com/matsuokashuhei/ghostty-shader-lab/blob/main/assets/newyork.png?raw=true)](assets/newyork.mp4)

- MP4: [assets/newyork.mp4](assets/newyork.mp4)

## Shaders

| File | Description |
| --- | --- |
| `shaders/neon_clock_lq.glsl` | Rain on a fogged window with a glowing neon clock (optimized lightweight version, ~1/12 GPU load) |
| `shaders/neon_clock_hq.glsl` | Rain on a fogged window with a glowing neon clock (original high-quality version) |
| `shaders/rain.glsl` | Rain bokeh on a fogged window |
| `shaders/skyscrapers.glsl` | Rainy night skyscrapers behind a fogged window |
| `shaders/newyork.glsl` | New York rainy night background shader |

## Usage

Add the shader path to `~/.config/ghostty/config.ghostty`:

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
