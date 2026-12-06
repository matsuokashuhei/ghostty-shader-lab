# ghostty-shader-lab

Custom GLSL background shaders for [Ghostty](https://ghostty.org/).

> **Special Thanks**: This repository is heavily inspired by [**mariuszostrowski/rain**](https://github.com/mariuszostrowski/rain) — a gorgeous native macOS Metal screen saver.

## Previews

## Cosmic Nebula

[![Cosmic Nebula Ghostty preview](assets/cosmic_nebula.png)](assets/cosmic_nebula.mp4)

- Preview MP4: [assets/cosmic_nebula.mp4](assets/cosmic_nebula.mp4)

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

## Cosmic Nebula: How the Effect Works & Customization

`shaders/cosmic_nebula.glsl` builds a retro analog-VHS cosmic background in five real-time GLSL stages, combined with a macOS CoreText SDF baker so any installed font (including Japanese or custom `.ttf`/`.otf` files) can be extruded into the spinning 3D emblem.

### 1. Rendering Pipeline (`shaders/cosmic_nebula.glsl`)

1. **Domain-Warped Golden Nebula (`evalNebula`)**
   - Uses two-stage rotated Fractal Brownian Motion (`fbm3` warping `fbm5`) plus a separate cosmic rift mask to carve ~35–40% deep inky space pockets against billowing burnt-ochre / warm-amber nebula clouds and a subtle dusty rose highlight on the right wing.
2. **Multi-Layer 3D Parallax Starfield (`evalStars`)**
   - Combines two rotated, outward-drifting pinpoint stardust grids with three depth-cycled foreground star layers (`zCycle`) that grow into soft glowing bokeh orbs and occasional 4-point diffraction flares as they pass the camera.
3. **Volumetric Prism Light Shafts (`evalPrismRays`)**
   - Renders broad painterly cobalt-blue, lavender-violet, and chartreuse-gold volumetric columns plus faint translucent vertical bars. Their intensity and reach are coupled to the emblem's rotation angle (`abs(cos(theta))`), blooming richly when face-on and collapsing cleanly when edge-on.
4. **3D Extruded Spinning Emblem & Baked Font SDF (`evalLogo3D` + `scripts/bake-emblem-sdf.swift`)**
   - `scripts/bake-emblem-sdf.swift` rasterizes any text and font via macOS CoreText/CoreGraphics at 4× supersampling (`640×160`), computes an exact linear-time Felzenszwalb–Huttenlocher 2D Euclidean Distance Transform, downsamples to an isotropic `160×40` 8-bit Signed Distance Field, and packs 4 texels per `uint32` into `CN_SDF_DATA[1600]` (~6.4 KB).
   - At runtime, `sdEmblem2D` performs O(1) bilinear SDF lookups inside an auto-sized analytic rounded-rectangle frame (`sdRoundBox`), extrudes the 2D shape into a slim beveled 3D plate (`sdLogoSlab3D`), and raymarches it with a long telephoto camera (`z = 5.6`) for satin-ivory front faces and dark metallic side highlights.
5. **Analog VHS Signal Pass (`evalVHSFrame`)**
   - Evaluates the nebula and starfield once per pixel, then applies a 5-tap horizontal low-pass filter in **NTSC YIQ color space** (~240 TVL softness) with asymmetric chroma bleed (warm amber left fringe) and luminance overshoot ringing (dark-teal right edge).
   - Adds a 3.4s startup vertical sync roll (glossy black VBlank sync bar aligned over the exact wrap seam + monochrome-to-color lock-in), low-frequency TBC wobble, periodic tracking glitches with head bounce, bottom/top head-switching warp, horizontal tape dropouts, overscan border wear, and shadow-boosted analog grain.
   - Composites cleanly behind Ghostty terminal text using `iChannel0` foreground-mask separation (`CN_BRIGHTNESS` / `CN_DIM_TEXT`).

### 2. Customizing Text, Font & Shader Knobs (macOS)

Change the spinning emblem text and font anytime with `scripts/set-cosmic-nebula-text.sh` (automatically bakes the SDF, updates `shaders/cosmic_nebula.glsl`, and reloads Ghostty via `SIGUSR2`):

```bash
# Use any installed macOS font (PostScript name or family name)
./scripts/set-cosmic-nebula-text.sh "YATTEIKI" --font "Futura-Bold"
./scripts/set-cosmic-nebula-text.sh "YATTEIKI" --font "ArialRoundedMTBold"
./scripts/set-cosmic-nebula-text.sh "YATTEIKI" --font "Impact"

# Japanese / Unicode text works out of the box
./scripts/set-cosmic-nebula-text.sh "やっていき" --font "HiraginoSans-W6"

# Or point directly to any .ttf / .otf / .ttc file
./scripts/set-cosmic-nebula-text.sh "YATTEIKI" --font "/path/to/CustomFont.ttf"

# Switch to the built-in procedural 70s rounded ASCII font (no baked table)
./scripts/set-cosmic-nebula-text.sh "YATTEIKI" --font builtin

# Search installed macOS font names
./scripts/set-cosmic-nebula-text.sh --list-fonts Futura
```

Top-level `#define` knobs in `shaders/cosmic_nebula.glsl`:

| Knob | Default | Description |
| --- | --- | --- |
| `CN_BRIGHTNESS` | `0.92` | Overall shader brightness |
| `CN_DIM_TEXT` | `0.16` | Highlight compression behind terminal text |
| `CN_SHOW_LOGO` | `1` | `1` = spinning 3D emblem, `0` = nebula + prism rays only |
| `CN_SPIN_SPEED` | `1.0` | Rotation speed multiplier (`1.0` = ~5s half-turn) |
| `CN_VHS_STRENGTH` | `1.0` | Analog VHS softness, YIQ chroma bleed, glitches & grain (`0.0..1.0`) |
| `CN_INTRO_GLITCH` | `1` | `1` = 3.4s VHS startup sync roll & color lock-in, `0` = skip |



