# ghostty-shader-lab

Custom GLSL background shaders for [Ghostty](https://ghostty.org/).

## Shaders

| File | Description |
| --- | --- |
| `shaders/neon_clock_lq.glsl` | Rain on a fogged window with a glowing neon clock (optimized lightweight version, ~1/12 GPU load with near-identical visual fidelity) |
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
