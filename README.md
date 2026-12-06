# ghostty-shader-lab

Custom GLSL background shaders for [Ghostty](https://ghostty.org/).

## Previews

### Neon Clock (`shaders/neon_clock_lq.glsl` / `shaders/neon_clock_hq.glsl`)

Rain on a fogged window with a glowing neon clock and bokeh streetlights.
`neon_clock_lq.glsl` preserves near-identical visual quality at ~1/12 the GPU load of `neon_clock_hq.glsl`.

[![Neon Clock Ghostty preview](assets/neon_clock.png)](assets/neon_clock.mp4)

- Video: [assets/neon_clock.mp4](assets/neon_clock.mp4)

### Rain (`shaders/rain.glsl`)

Rain bokeh and trickling water drops on a fogged window.

[![Rain Ghostty preview](assets/rain.png)](assets/rain.mp4)

- Video: [assets/rain.mp4](assets/rain.mp4)

### Skyscrapers (`shaders/skyscrapers.glsl`)

Rainy night skyscrapers and city lights behind a fogged window.

[![Skyscrapers Ghostty preview](assets/skyscrapers.png)](assets/skyscrapers.mp4)

- Video: [assets/skyscrapers.mp4](assets/skyscrapers.mp4)

### New York (`shaders/newyork.glsl`)

Rainy New York street perspective behind water-beaded glass.

[![New York Ghostty preview](assets/newyork.png)](assets/newyork.mp4)

- Video: [assets/newyork.mp4](assets/newyork.mp4)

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
