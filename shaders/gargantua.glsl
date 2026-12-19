// =============================================================================
// Interstellar — Gargantua Black Hole — Ghostty Background Shader
// Relativistic Schwarzschild geodesic raymarching with volumetric molten
// accretion disk, Doppler beaming, razor-sharp photon ring, Miller's planet,
// and cinematic film halation.
// =============================================================================
//
// Customization knobs:
//   BH_BRIGHTNESS   : Overall brightness multiplier (0.85 .. 1.05)
//   BH_DIM_TEXT     : Subtle highlight compression for terminal text legibility (0.0 .. 0.45)
//   BH_SPEED        : Accretion disk orbital & plasma flow speed multiplier (1.0 = serene slow)
//   BH_SHOW_PLANET  : 1 = show Miller's planet silhouette with crescent rim light, 0 = hide
//   BH_GLOW         : Optical bloom & lens halation strength (0.0 .. 1.5)
//   BH_FILM_GRAIN   : IMAX 70mm silver-halide film grain & optical texture (0.0 .. 2.0)
//   BH_TOP_FADE     : Smooth top-edge fade into iBackgroundColor to blend with titlebar (0.0 .. 0.3)
// =============================================================================

#define BH_BRIGHTNESS   0.95
#define BH_DIM_TEXT     0.15
#define BH_SPEED        1.0
#define BH_SHOW_PLANET  1
#define BH_GLOW         1.0
#define BH_FILM_GRAIN   1.0
#define BH_TOP_FADE     0.12

const float PI  = 3.14159265359;
const float TAU = 6.28318530718;

// ───────────────────────── Utilities & Noise ─────────────────────────

float sat(float x) { return clamp(x, 0.0, 1.0); }
vec3  sat3(vec3 x) { return clamp(x, 0.0, 1.0); }

mat2 rot2(float a) {
    float c = cos(a), s = sin(a);
    return mat2(c, -s, s, c);
}

float hash11(float p) {
    p = fract(p * 0.1031);
    p *= p + 33.33;
    p *= p + p;
    return fract(p);
}

float hash12(vec2 p) {
    vec3 p3 = fract(vec3(p.xyx) * 0.1031);
    p3 += dot(p3, p3.yzx + 33.33);
    return fract((p3.x + p3.y) * p3.z);
}

vec3 hash32(vec2 p) {
    vec3 p3 = fract(vec3(p.xyx) * vec3(0.1031, 0.1030, 0.0973));
    p3 += dot(p3, p3.yxz + 33.33);
    return fract((p3.xxy + p3.yzz) * p3.zyx);
}

float vnoise2(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    vec2 u = f * f * (3.0 - 2.0 * f);
    float a = hash12(i);
    float b = hash12(i + vec2(1.0, 0.0));
    float c = hash12(i + vec2(0.0, 1.0));
    float d = hash12(i + vec2(1.0, 1.0));
    return mix(mix(a, b, u.x), mix(c, d, u.x), u.y);
}

float fbm4(vec2 p) {
    float v = 0.0;
    float a = 0.5;
    const mat2 m = mat2(0.80, -0.60, 0.60, 0.80);
    for (int i = 0; i < 4; i++) {
        v += a * vnoise2(p);
        p = m * p * 2.02 + vec2(17.3, 9.2);
        a *= 0.5;
    }
    return v;
}

float fbm3(vec2 p) {
    float v = 0.0;
    float a = 0.5;
    const mat2 m = mat2(0.80, -0.60, 0.60, 0.80);
    for (int i = 0; i < 3; i++) {
        v += a * vnoise2(p);
        p = m * p * 2.05 + vec2(11.7, 5.4);
        a *= 0.5;
    }
    return v;
}

// ───────────────────── Blackbody / Gargantua Palette ─────────────────────

vec3 gargantuaColor(float temp, float archShift) {
    // Deep volcanic embers -> rich burnt copper -> glowing molten orange -> champagne -> pure white
    vec3 c0 = vec3(0.024, 0.008, 0.003);
    vec3 c1 = vec3(0.390, 0.115, 0.018);
    vec3 c2 = vec3(0.940, 0.425, 0.088);
    vec3 c3 = vec3(1.000, 0.740, 0.375);
    vec3 c4 = vec3(1.000, 0.905, 0.835);
    vec3 c5 = vec3(1.000, 0.985, 0.975);

    vec3 col = mix(c0, c1, smoothstep(0.00, 0.25, temp));
    col = mix(col, c2, smoothstep(0.22, 0.58, temp));
    col = mix(col, c3, smoothstep(0.54, 1.02, temp));
    col = mix(col, c4, smoothstep(0.95, 1.48, temp));
    col = mix(col, c5, smoothstep(1.40, 2.15, temp));

    // Gravitationally lensed upper/lower arches have a cool rose-champagne / pale ivory silk tint
    vec3 archTint = vec3(dot(col, vec3(0.36, 0.49, 0.15))) * vec3(1.07, 0.94, 0.88);
    col = mix(col, mix(col, archTint, 0.62), archShift * smoothstep(0.26, 1.15, temp));
    return col;
}

// Time-stable swirling molten cloud noise (crossfaded Keplerian shear never degrades over hours!)
vec2 evalSwirlClouds(vec2 xz, float r, float t, float sliceNorm) {
    float cycle = 16.0 / max(BH_SPEED, 0.05);
    float ph1 = fract(t / cycle);
    float ph2 = fract(t / cycle + 0.5);
    float w1  = 1.0 - abs(ph1 * 2.0 - 1.0); // smooth triangle blend (0 -> 1 -> 0)
    float w2  = 1.0 - w1;

    // Differential rotation angle per phase (flows left-to-right across z > 0 foreground!)
    float angSpeed = 1.65 / pow(max(r * 0.32, 0.48), 0.92);
    float swirlTwist = log(max(r, 0.5)) * 1.35;

    // Sample 1
    vec2 p1 = rot2(ph1 * angSpeed - swirlTwist) * xz;
    // Sample 2 (offset phase)
    vec2 p2 = rot2(ph2 * angSpeed - swirlTwist + 2.1) * xz;

    // Warp + ridged billowy lava cloud texture in 2D disk space (no polar stretching artifacts!)
    vec2 sOff = vec2(sliceNorm * 0.32, -sliceNorm * 0.24);
    float m1 = fbm4(p1 * 0.58 + sOff);
    float d1 = fbm3(p1 * 1.42 + vec2(m1 * 1.85, -m1 * 1.35) - sOff);
    float r1 = pow(sat(1.0 - abs(d1 * 2.0 - 1.0)), 1.95);

    float m2 = fbm4(p2 * 0.58 - sOff + vec2(7.3, 4.1));
    float d2 = fbm3(p2 * 1.42 + vec2(m2 * 1.85, -m2 * 1.35) + sOff + vec2(3.7, 9.1));
    float r2 = pow(sat(1.0 - abs(d2 * 2.0 - 1.0)), 1.95);

    float macro = m1 * w1 + m2 * w2;
    float ridge = r1 * w1 + r2 * w2;
    return vec2(macro, ridge);
}

// ───────────────────── Multi-Slice Volumetric Accretion Disk ─────────────────────

vec4 evalDiskSlice(vec3 p, vec3 rayDir, float t, float totalBend, int crossingIdx, float sliceNorm) {
    float r = length(p.xz);
    const float rIn  = 1.65;
    const float rOut = 16.8;
    if (r < rIn * 0.94 || r > rOut) return vec4(0.0);

    float innerFade = smoothstep(rIn * 0.95, rIn + 0.30, r);
    float outerFade = 1.0 - smoothstep(5.8, rOut, r);
    float rNorm = sat((r - rIn) / (rOut - rIn));
    float radialFalloff = pow(1.0 - rNorm, 1.55);

    // Separate foreground disk (z > 0, nearly unbent ray) from gravitationally lensed rear/upper/lower arches
    float isLensed = smoothstep(0.28, 0.92, totalBend);
    float isFront  = smoothstep(-0.3, 1.8, p.z) * (1.0 - isLensed);

    // Periodic azimuthal flow for concentric silk grooves (infinite stable loop!)
    float phi = atan(p.x, p.z);
    float omega = 0.22 * BH_SPEED / pow(max(r * 0.36, 0.52), 1.05);
    float animPhi = phi - t * omega;
    float logR = log(max(r, 0.5));
    float spiralAngle = animPhi + logR * 3.6 + sliceNorm * 0.14;
    vec2 sp1 = vec2(cos(spiralAngle), sin(spiralAngle));
    vec2 sp2 = vec2(cos(spiralAngle * 2.0 - 0.8), sin(spiralAngle * 2.0 - 0.8));

    float aaDamp = smoothstep(0.06, 0.28, abs(rayDir.y)) * mix(1.0, 0.45, isFront);

    // 1) Razor-fine concentric multi-ring silk grooves + subtle gritty plasma micro-texture
    float g1 = vnoise2(vec2(r * 4.6,         sp1.x * 0.65 + sp1.y * 0.45));
    float g2 = vnoise2(vec2(r * 10.8 + 3.4,  sp2.x * 0.80 - sp2.y * 0.55));
    float g3 = vnoise2(vec2(r * 21.5 - 6.1,  sp1.y * 0.95 + sp2.x * 0.45));
    float g4 = vnoise2(vec2(r * 38.0 + 11.3, sp1.x * 1.05));
    float grit = vnoise2(vec2(r * 18.0, animPhi * 16.0 + r * 2.5));
    float grooves = g1 * 0.38 + g2 * 0.30 + g3 * (0.18 * (0.35 + 0.65 * aaDamp))
                  + g4 * (0.10 * aaDamp) + grit * (0.09 * (0.35 + 0.65 * aaDamp));
    float fineStreaks = smoothstep(0.22, 0.78, grooves);
    float sharpRings  = pow(sat(grooves * 1.18), 2.05);

    // 2) Billowy 2D swirling molten lava clouds & dark volcanic troughs (hero foreground texture!)
    vec2 clouds = evalSwirlClouds(p.xz, r, t, sliceNorm);
    float nMacro = clouds.x;
    float ridged = clouds.y;
    // Dramatic contrast: dark obsidian dust valleys separating incandescent amber/gold lava waves
    float molten = smoothstep(0.28, 0.82, nMacro * 0.48 + ridged * 0.64);
    float hotCrests = pow(sat(ridged * 1.12), 2.2) * smoothstep(0.32, 0.76, nMacro);

    // 3) Outer-left sparkling cosmic dust tail dissolving softly into the void
    float dustSpark = pow(vnoise2(vec2((animPhi + PI) * 28.0 + r * 4.8, r * 13.0) * 1.85), 5.2)
                    * smoothstep(4.5, 11.5, r) * (1.0 - smoothstep(12.5, rOut, r));

    // 4) Relativistic Doppler Beaming (left approaching side blazes pure incandescent white!)
    vec3 orbVelDir = normalize(vec3(p.z, 0.0, -p.x) + vec3(1e-5));
    float approach = dot(orbVelDir, -rayDir);
    float beta = clamp(0.58 / sqrt(max(r * 0.52, 0.70)), 0.06, 0.62);
    float doppler = pow(1.0 / max(1.0 - beta * approach, 0.25), 2.35);

    // Left approaching inner neck & diagonal blazing plasma cascade
    float leftSide    = sat(-p.x / max(r, 0.01));
    float neckFocus   = exp(-max(r - rIn, 0.0) * 0.40) * pow(leftSide, 1.50);
    float leftCascade = exp(-pow((p.x + 3.6) / 2.7, 2.0)) * exp(-pow((p.z - 0.5) / 3.2, 2.0))
                      * (0.52 + 0.78 * molten);

    // Foreground emphasizes billowing lava crests; lensed arches emphasize crisp concentric silk rings
    float fgTex   = (0.04 + 1.45 * molten + 1.35 * hotCrests) * (0.55 + 0.65 * fineStreaks);
    float archTex = (0.10 + 1.72 * sharpRings) * (0.52 + 0.62 * molten);
    float tex     = mix(archTex, fgTex, isFront);

    // Deep dark smoky dust canyons carving across foreground disk for rich 3D depth!
    float darkCanyon = smoothstep(0.24, 0.74, nMacro * 0.78 + grooves * 0.22);
    float fgShadow   = mix(1.0, 0.10 + 0.90 * darkCanyon, isFront * smoothstep(2.0, 5.5, r));
    // Dark smoky underside edge on the foreground band crossing the right side of the shadow
    float lowerLip   = smoothstep(0.10, 0.85, -sliceNorm) * isFront * smoothstep(2.4, 7.0, p.z);
    float lipDark    = 1.0 - 0.72 * lowerLip * (0.45 + 0.55 * smoothstep(-1.5, 3.0, p.x));

    // Secondary lensed crossing (underneath the black hole shadow)
    float orderGain = (crossingIdx == 0) ? 1.0 : (crossingIdx == 1 ? 0.86 : 0.58);

    float graze = clamp(0.42 / max(abs(rayDir.y) + 0.24, 0.24), 0.68, 1.75);

    float intensity = tex * fgShadow * lipDark * innerFade * outerFade
                    * (0.06 + 1.52 * radialFalloff) * graze * orderGain;
    intensity += dustSpark * 1.35 * outerFade * (0.28 + 0.85 * leftSide);

    // Color temperature:
    // Foreground right/middle stays richly fiery molten orange-amber over dark obsidian dust;
    // Left approaching neck & cascade blaze incandescent white-peach;
    // Upper/lower lensed arches shimmer pale champagne-ivory fading to warm bronze outside.
    float rightCool = 1.0 - 0.38 * isFront * smoothstep(-1.0, 3.8, p.x);
    float fgTemp    = (0.16 + 0.60 * radialFalloff + 0.58 * hotCrests + 0.28 * ridged) * rightCool
                    * mix(0.46, 1.15, sat((doppler - 0.28) / 2.2))
                    + 1.40 * neckFocus + 1.25 * leftCascade;
    float archTemp  = (0.30 + 1.15 * radialFalloff + 0.50 * sharpRings)
                    * mix(0.54, 1.50, sat((doppler - 0.28) / 2.2))
                    + 1.08 * neckFocus + 0.65 * leftCascade;
    float temp = mix(archTemp, fgTemp, isFront);

    float lumBoost = mix(0.48 + 0.64 * doppler, 0.40 + 0.46 * doppler, isFront)
                   + 1.38 * neckFocus + 1.18 * leftCascade;

    vec3 emitCol = gargantuaColor(temp, isLensed) * intensity * lumBoost;

    // Opacity: substantial dark dust body in foreground disk crisply masks the lower arch behind it
    float dustBody = isFront * smoothstep(1.9, 6.0, r) * (0.56 + 0.44 * (1.0 - molten));
    float opacity = sat((0.20 + 0.62 * tex * 0.46 + dustBody * 0.80) * innerFade * outerFade * (0.38 + 0.62 * radialFalloff));
    opacity = mix(opacity * 0.72, sat(opacity * 1.34), isFront);

    return vec4(emitCol, opacity);
}

const float DISK_LIMIT = 17.0;

// 3-slice slab integrator for foreground billowing 3D cloud depth & anti-aliased richness
vec4 evalDiskCrossing(vec3 hitPos, vec3 hitDir, float t, float totalBend, int crossingIdx) {
    float r = length(hitPos.xz);
    if (r < 1.55 || r > DISK_LIMIT) return vec4(0.0);

    float isLensed = smoothstep(0.28, 0.90, totalBend);
    if (isLensed > 0.65 || crossingIdx > 0) {
        return evalDiskSlice(hitPos, hitDir, t, totalBend, crossingIdx, 0.0);
    }

    float halfH = mix(0.05, 0.30, smoothstep(2.0, 12.5, r));
    float slabDs = min(halfH / max(abs(hitDir.y), 0.14), 1.40);

    vec3 accCol = vec3(0.0);
    float accTrans = 1.0;

    const float offs[3] = float[3](-0.65, 0.0, 0.65);
    const float wts[3]  = float[3](0.32, 0.44, 0.32);
    for (int s = 0; s < 3; s++) {
        vec3 sp = hitPos + hitDir * (offs[s] * slabDs);
        vec4 sl = evalDiskSlice(sp, hitDir, t, totalBend, crossingIdx, offs[s]);
        float a = sat(sl.a * wts[s] * 1.65);
        accCol += accTrans * sl.rgb * wts[s] * 1.15;
        accTrans *= (1.0 - a);
    }

    return vec4(accCol, 1.0 - accTrans);
}

// ───────────────────── Miller's Planet (Left Silhouette) ─────────────────────

vec4 evalPlanet(vec2 pFromBH, float bhX, float aspect) {
    // Anchored relative to Gargantua so it always floats in the dark void outside the upper arch
    // Matches (0.435, 0.354) in 16:9 while adapting cleanly to square/narrow Ghostty panes
    float planetOffX = max(-0.820, -(bhX - 0.14) * aspect);
    vec2 d = pFromBH - vec2(planetOffX, 0.008);
    float radius = 0.0170;
    float dist = length(d);

    float aa = 0.0012;
    float mask = 1.0 - smoothstep(radius - aa, radius + aa, dist);
    if (mask < 0.001) return vec4(0.0);

    vec2 p = d / radius;
    float z = sqrt(max(1.0 - dot(p, p), 0.0));
    vec3 N = normalize(vec3(p.x, p.y, z));

    // Crisp white crescent rim lit by Gargantua's blazing left flare
    vec3 L = normalize(vec3(0.95, -0.14, -0.28));
    vec3 V = vec3(0.0, 0.0, 1.0);

    float ndotl = sat(dot(N, L));
    float fres  = pow(1.0 - sat(dot(N, V)), 3.0);
    float crescent = smoothstep(0.06, 0.54, ndotl) * (0.32 + 1.85 * fres);
    float grazing  = pow(sat(dot(N, normalize(vec3(0.985, -0.10, -0.10)))), 4.6) * fres;

    // Pitch-black silhouette body contrasts cleanly against the faint cosmic haze behind it
    vec3 nightCol = vec3(0.005, 0.004, 0.005);
    vec3 rimCol   = vec3(1.00, 0.94, 0.88) * (crescent * 0.92 + grazing * 1.80);

    return vec4(nightCol + rimCol, mask);
}

// ───────────────────── IMAX 70mm Film Emulation Pipeline ─────────────────────
// Emulates Kodak Vision3 500T 65mm/70mm negative printed to Kodak 2383:
//   - Resolution-independent organic silver-halide grain (clumped + fine tri-pack RGB layers @ 24fps)
//   - Deep red-amber film emulsion halation & subtle anamorphic Panavision streak
//   - Kodak 2383 filmic S-curve with lifted velvety toe, creamy warm shoulder & subtle vignette
//   - Ultra-subtle 24fps projector gate breathing

// Organic Gaussian-like silver-halide noise centered at 0.0 (tri-pack R/G/B emulsion)
vec3 filmGrainLayer(vec2 coord, float frameSeed) {
    vec2 i = floor(coord);
    vec2 f = fract(coord);
    vec2 u = f * f * (3.0 - 2.0 * f);

    vec2 sOff = vec2(hash11(frameSeed * 13.7 + 1.3), hash11(frameSeed * 29.1 + 7.9)) * 197.0;
    vec3 a = hash32(i + sOff);
    vec3 b = hash32(i + vec2(1.0, 0.0) + sOff);
    vec3 c = hash32(i + vec2(0.0, 1.0) + sOff);
    vec3 d = hash32(i + vec2(1.0, 1.0) + sOff);
    return mix(mix(a, b, u.x), mix(c, d, u.x), u.y) - 0.5;
}

vec3 applyIMAXFilm(vec3 col, vec2 uvTop, vec2 res, vec2 pTilt, float t) {
    float filmAmt = max(BH_FILM_GRAIN, 0.0);
    float frame24 = floor(t * 24.0);

    // 1) Subtle Panavision anamorphic horizontal lens streak & warm Kodak emulsion halation
    if (filmAmt > 0.001) {
        // Horizontal anamorphic flare whispering across the blazing left neck
        vec2 dAna = pTilt - vec2(-0.37, 0.01);
        float anaBar = exp(-abs(dAna.y) * 28.0) * exp(-abs(dAna.x) * 1.65);
        col += vec3(0.95, 0.78, 0.62) * anaBar * 0.085 * filmAmt;

        // Kodak Vision3 red-orange optical halation bleeding around high-energy highlights
        float hiEnergy = max(max(col.r, col.g), col.b);
        float halation = smoothstep(0.62, 1.95, hiEnergy);
        col += vec3(0.24, 0.055, 0.018) * halation * 0.28 * filmAmt;
    }

    // 2) Filmic Kodak 2383-inspired ACES tone curve (rich midtone contrast, creamy warm highlights)
    col = max(col, vec3(0.0));
    col = (col * (2.51 * col + 0.03)) / (col * (2.43 * col + 0.59) + 0.14);
    col = pow(sat3(col), vec3(0.95, 0.98, 1.03));

    if (filmAmt > 0.001) {
        // Slight analog print saturation & subtle shadow/highlight split-tone
        float lum = dot(col, vec3(0.299, 0.587, 0.114));
        col = mix(vec3(lum), col, 0.94); // gentle cinema film desaturation vs harsh digital RGB

        // Lifted velvety Kodak film toe (eliminates sterile digital #000000 flatness!)
        vec3 filmToe = vec3(0.013, 0.011, 0.012);
        col = filmToe + col * (1.0 - filmToe);
        // Creamy highlight roll-off (authentic print film shoulder never clips to harsh 1.000)
        col = col / (1.0 + col * 0.055);
        // Subtle cinema print split-tone: whisper of cool slate in deepest shadows, warm ivory in highlights
        vec3 shadowTint = vec3(0.96, 0.98, 1.03);
        vec3 highTint   = vec3(1.02, 0.99, 0.95);
        col *= mix(shadowTint, highTint, smoothstep(0.05, 0.75, lum));

        // 3) Organic optical lens vignetting (natural 65mm glass falloff at corners)
        vec2 vc = (uvTop - 0.5) * vec2(1.08, 1.0);
        float vig = 1.0 - smoothstep(0.32, 0.96, length(vc)) * 0.26;
        col *= vig;

        // 4) Authentic 24fps IMAX 70mm Silver-Halide Film Grain (resolution-independent physical grain size!)
        // Normalizing to 720p-equivalent grain pitch ensures crisp, tactile gritty cinema texture on 4K/Retina displays
        vec2 grainCoord = uvTop * vec2(res.x / max(res.y, 1.0) * 720.0, 720.0);

        // Two-scale organic silver-halide grain:
        //   - Fine crisp silver crystals (pitch ~0.88x)
        //   - Organic clumped emulsion grains (pitch ~0.44x) that break up smooth CG gradients!
        vec3 gFine  = filmGrainLayer(grainCoord * 0.88, frame24);
        vec3 gClump = filmGrainLayer(grainCoord * 0.44 + vec2(37.2, 19.8), frame24 + 53.0);
        // Add micro high-frequency sparkle so grain feels authentically gritty, never blurry
        vec3 gSharp = hash32(floor(grainCoord * 1.25) + vec2(frame24 * 17.3, frame24 * 9.7)) - 0.5;

        vec3 rawGrain = gFine * 0.44 + gClump * 0.36 + gSharp * 0.28;

        // Blend monochrome luminance grain (74%) + subtle tri-pack color emulsion chroma grain (26%)
        float lumaGrain = dot(rawGrain, vec3(0.30, 0.59, 0.11));
        vec3 filmGrain  = mix(vec3(lumaGrain), rawGrain, 0.26);

        // Realistic film density curve:
        //   - Tactile dark-void grain in shadows (so space feels like projected celluloid, not flat black)
        //   - Peak rich gritty texture through lower-mids & amber disk midtones
        //   - Naturally tapers in peak white highlights (authentic negative-to-print response)
        float lumNow = dot(col, vec3(0.299, 0.587, 0.114));
        float midPeak = 1.0 - pow(abs(sat(lumNow) - 0.32) / 0.68, 1.50);
        float grainEnv = mix(0.75, 1.42, sat(midPeak)) * (1.0 - smoothstep(0.78, 1.02, lumNow) * 0.55);

        // Apply film grain (multiplicative + additive blend mimics true silver density modulation!)
        float grainStrength = 0.125 * filmAmt * grainEnv;
        col += filmGrain * grainStrength * (0.68 + 0.72 * sqrt(max(lumNow, 0.025)));

        // 5) Subtle 24fps cinema projector lamp breathing (±1.0%)
        float flicker = 1.0 + (hash11(frame24 * 41.3 + 3.1) - 0.5) * 0.020 * filmAmt;
        col *= flicker;
    }

    return sat3(col);
}

// ───────────────────── Core Gargantua Scene Evaluator ─────────────────────

vec3 evalGargantua(vec2 uvTop, vec2 res, float aspect, float t) {
    // Ultra-subtle 24fps film gate micro-weave (~0.28px) so the frame feels optically projected
    float frame24 = floor(t * 24.0);
    vec2 gateWeave = (vec2(hash11(frame24 * 11.3), hash11(frame24 * 23.7)) - 0.5)
                   * (0.55 / max(res.y, 1.0)) * min(max(BH_FILM_GRAIN, 0.0), 1.2);
    uvTop += gateWeave;

    float normAspect = max(aspect, 0.75);
    float bhX = mix(0.78, 0.896, sat((normAspect - 0.85) / 0.85));
    float bhY = 0.362;

    // Local coordinates centered on black hole, y pointing UP
    vec2 p = vec2((uvTop.x - bhX) * aspect, bhY - uvTop.y);

    // Tilt disk +15.2 degrees (lower-left to upper-right)
    float tilt = 0.265;
    vec2 pTilt = rot2(tilt) * p;

    // Camera cleanly outside accretion disk (camDist = 21.5 > rOut = 16.8)
    float camDist = 21.5;
    float camElev = 0.098;
    vec3 ro = vec3(0.0, camDist * sin(camElev), camDist * cos(camElev));

    vec3 camFwd   = normalize(-ro);
    vec3 camRight = normalize(cross(camFwd, vec3(0.0, 1.0, 0.0)));
    vec3 camUp    = cross(camRight, camFwd);

    // Apparent shadow radius ~0.325 of screen height matching ref_frame_2s.png
    float focal = 1.90;
    vec3 rd = normalize(camFwd * focal + camRight * pTilt.x + camUp * pTilt.y);

    // Exact Schwarzschild null geodesic integration (r_s = 1.0)
    vec3 pos = ro;
    vec3 dir = rd;
    vec3 angMom = cross(pos, dir);
    float h2 = dot(angMom, angMom);

    // Rotational symmetry makes the ray's angular sweep depend only on h.
    // Numerically bounded for this camera, step rule and disk radii [1.55, 17].
    // Recheck these bounds if any of those change. In both ranges the sweep
    // through the disk is < PI, so the ray crosses its plane at most once.
    float h = sqrt(h2);
    bool captured = h < 3.5;  // Falls into the horizon.
    bool wide = h > 6.25;     // Closest approach > 5.6, far outside the ring.
    bool singleCrossing = captured || wide;

    // At sweep angle theta, a plane crossing requires
    // pTilt.y = -length(pTilt) * tan(camElev) * cot(theta).
    // Padded bounds from sweeping h: captured y <= 0.068, wide y >= -0.696,
    // wide y * (h - 5.8) <= 0.360, and no disk hits above h = 17.27.
    bool missesDisk = (captured && pTilt.y > 0.09) ||
                      (wide && (h > 17.5 || pTilt.y < -0.75 || pTilt.y * (h - 5.8) > 0.40));

    vec3 accumLight = vec3(0.0);
    float transmittance = 1.0;
    float minR = 1e6;
    float totalBend = 0.0;
    bool hitHorizon = false;
    int crossings = 0;

    const float rHorizon = 1.02;
    const int MAX_STEPS  = 104;

    // Skip only the geodesic integration. Glow, planet and film still apply.
    int stepLimit = missesDisk ? 0 : MAX_STEPS;
    for (int i = 0; i < stepLimit; i++) {
        float r2 = dot(pos, pos);
        float r  = sqrt(r2);
        minR = min(minR, r);

        if (r < rHorizon) {
            hitHorizon = true;
            break;
        }
        // An outbound ray beyond the disk can no longer affect minR or emission.
        if (r > DISK_LIMIT && dot(pos, dir) > 0.0) {
            break;
        }

        float stepSize = clamp(r * 0.095, 0.030, 1.05);
        if (r < 3.5) {
            stepSize = min(stepSize, max((r - rHorizon) * 0.22, 0.024));
        }

        float invR5 = 1.0 / (r2 * r2 * r);
        vec3 acc0 = (-1.5 * h2 * invR5) * pos;

        vec3 midPos = pos + dir * (stepSize * 0.5) + acc0 * (0.125 * stepSize * stepSize);
        float midR2 = dot(midPos, midPos);
        float midR  = sqrt(midR2);
        vec3 accMid = (-1.5 * h2 / (midR2 * midR2 * midR)) * midPos;

        vec3 nextPos = pos + dir * stepSize + accMid * (0.5 * stepSize * stepSize);
        vec3 nextDir = normalize(dir + accMid * stepSize);

        totalBend += length(nextDir - dir);

        if ((pos.y > 0.0 && nextPos.y <= 0.0) || (pos.y < 0.0 && nextPos.y >= 0.0)) {
            float frac = clamp(abs(pos.y) / max(abs(pos.y - nextPos.y), 1e-6), 0.0, 1.0);
            vec3 hitPos = mix(pos, nextPos, frac);
            vec3 hitDir = normalize(mix(dir, nextDir, frac));

            vec4 d0 = evalDiskCrossing(hitPos, hitDir, t, totalBend, crossings);
            if (d0.a > 0.001 || dot(d0.rgb, vec3(1.0)) > 0.001) {
                accumLight += transmittance * d0.rgb;
                transmittance *= (1.0 - d0.a);
                crossings++;
                if (transmittance < 0.015) {
                    transmittance = 0.0;
                    break;
                }
            }
            if (singleCrossing) break;
        }

        pos = nextPos;
        dir = nextDir;
    }

    // Razor-sharp relativistic photon ring tracing the entire shadow edge (top, left, and bottom glint!)
    if (!singleCrossing && !hitHorizon) {
        float photonRing = exp(-pow((minR - 1.504) / 0.028, 2.0));
        float innerHalo  = exp(-pow((minR - 1.56)  / 0.09,  2.0)) * 0.25;
        float bottomGlint = exp(-pow((pTilt.x - 0.05) / 0.14, 2.0)) * step(pTilt.y, -0.15) * 1.45;
        float topGlint    = exp(-pow((pTilt.x + 0.02) / 0.26, 2.0)) * step(0.15, pTilt.y) * 0.55;
        float leftWeight  = 0.78 + 0.62 * sat(-pTilt.x * 1.5 + 0.15) + bottomGlint + topGlint;
        vec3 prCol = mix(vec3(1.00, 0.90, 0.80), vec3(1.00, 0.99, 0.98), sat(photonRing));
        accumLight += transmittance * prCol * (photonRing * 2.15 + innerHalo) * leftWeight;
    }

    // Deep pitch-black cosmic void & pure black event horizon interior
    vec3 col = accumLight + vec3(0.0018, 0.0016, 0.0016) * transmittance;

    // ── Focused Cinematic Optical Halation & Lens Bloom
    // Tightly anchored to the incandescent left neck & upper-left plasma surge;
    // keeps the lower shadow, lower arch, and outer space crystal-clear!
    float glowAmt = max(BH_GLOW, 0.0);
    if (glowAmt > 0.001) {
        float shadowDist = length(pTilt);
        float outsideShadow = smoothstep(0.285, 0.355, shadowDist);

        // 1) Blazing white-peach core centered on the left disk-to-arch junction (kept ABOVE lower arch!)
        vec2 flareCenter = vec2(-0.370, 0.012);
        vec2 dFlare = pTilt - flareCenter;
        // Asymmetrically tighter downward so no hazy white ball bleeds over the dark underside of the disk
        float yStretch = (dFlare.y < 0.0) ? 7.8 : 4.2;
        float flareCore = exp(-dot(vec2(dFlare.x * 6.4, dFlare.y * yStretch),
                                   vec2(dFlare.x * 6.4, dFlare.y * yStretch)));

        // 2) Elongated incandescent plasma flare running down-left along the upper disk shoulder
        vec2 dShoulder = pTilt - vec2(-0.56, -0.025);
        float shY = (dShoulder.y < 0.0) ? 13.0 : 8.5;
        float shoulderGlow = exp(-dot(vec2(dShoulder.x * 3.4, dShoulder.y * shY),
                                      vec2(dShoulder.x * 3.4, dShoulder.y * shY)));

        // 3) Subtle film halation softly veiling ONLY the left inner rim of the black hole shadow
        vec2 dRim = pTilt - vec2(-0.295, 0.015);
        float leftRimVeil = exp(-dot(dRim * vec2(4.6, 3.6), dRim * vec2(4.6, 3.6))) * 0.22;

        col += vec3(1.00, 0.95, 0.92) * flareCore    * 1.25 * mix(0.26, 1.0, outsideShadow) * glowAmt;
        col += vec3(1.00, 0.89, 0.78) * shoulderGlow * 0.56 * outsideShadow * glowAmt;
        col += vec3(0.86, 0.75, 0.68) * leftRimVeil  * (1.0 - outsideShadow) * glowAmt;

        // 4) Delicate tight halo hugging the lensed Einstein ring
        float archRingGlow = exp(-pow((shadowDist - 0.40) / 0.08, 2.0)) * outsideShadow;
        float archBias = 0.32 + 0.75 * sat(-pTilt.x * 1.4 + 0.15);
        col += vec3(0.55, 0.38, 0.28) * archRingGlow * archBias * 0.13 * glowAmt;

        // 5) Faint warm cosmic backlight extending subtly past Miller's planet (reveals the dark planet silhouette!)
        float cosmicHaze = exp(-dot((p + vec2(0.18, -0.02)) * vec2(1.05, 1.35),
                                    (p + vec2(0.18, -0.02)) * vec2(1.05, 1.35))) * outsideShadow;
        col += vec3(0.050, 0.036, 0.028) * cosmicHaze * 0.58 * glowAmt;
    }

    // ── Composite Miller's Planet in foreground space (crisp dark sphere against subtle cosmic haze)
#if BH_SHOW_PLANET == 1
    vec4 planet = evalPlanet(p, bhX, aspect);
    col = mix(col, planet.rgb, planet.a);
#endif

    // ── IMAX 70mm Film Emulation (Kodak Vision3 grain, halation, 2383 tone curve & gate breathing)
    col = applyIMAXFilm(col, uvTop, res, pTilt, t);

    return col;
}

// ───────────────────────── Main Ghostty Entrypoint ─────────────────────────

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 res = max(iResolution.xy, vec2(1.0));
    vec2 uvScreen = fragCoord / res;
    // Ghostty Metal backend passes top-down fragCoord (y = 0 at top, 1 at bottom)
    vec2 uvTop = uvScreen;
    float aspect = res.x / res.y;
    float t = iTime;

    vec4 term = texture(iChannel0, uvScreen);
    vec3 termStraight = term.rgb / max(term.a, 0.001);
    float distPremul   = length(term.rgb - iBackgroundColor * term.a);
    float distStraight = length(termStraight - iBackgroundColor);
    float bgDiff       = min(distPremul, distStraight);
    float fgMask       = smoothstep(0.015, 0.14, bgDiff);

    // Fully covered terminal pixels never use the background.
    if (fgMask == 1.0) {
        fragColor = vec4(termStraight, 1.0);
        return;
    }

    vec3 sceneCol = evalGargantua(uvTop, res, aspect, t);

    // ── Composite behind Ghostty terminal content with crisp text legibility
    vec3 bg = sceneCol * BH_BRIGHTNESS;
    if (BH_DIM_TEXT > 0.001) {
        float maxC = max(bg.r, max(bg.g, bg.b));
        bg /= (1.0 + maxC * BH_DIM_TEXT);
    }
    if (BH_TOP_FADE > 0.001) {
        float topFade = smoothstep(0.0, BH_TOP_FADE, uvTop.y);
        bg = mix(iBackgroundColor, bg, topFade);
    }

    vec3 finalRgb = mix(bg, termStraight, fgMask);
    fragColor = vec4(finalRgb, 1.0);
}
