// =============================================================================
// New York — Rainy Manhattan Avenue Behind Wet Rain-Streaked Glass
// Ghostty Custom Shader
// =============================================================================
//
// Customization knobs:
//   RAIN_BRIGHTNESS   : Overall brightness (default 0.68; matched to terminal readability)
//   RAIN_DIM_TEXT     : Subtle highlight compression for terminal legibility (0.0 .. 1.0)
//   SHOW_CARS         : 0 = background & rain atmosphere only, 1 = enable moving traffic
//   TRAFFIC_SPEED     : Speed multiplier for moving cars when SHOW_CARS == 1
//   RAIN_RIVULETS     : Intensity of sinuous vertical rainwater streams on the glass (0.0 .. 1.5)
//   RAIN_CAMERA_DRIFT : Subtle handheld parallax drift (0.0 = still, 1.0 = subtle)
//   RAIN_TOP_FADE     : Smooth top-edge fade into iBackgroundColor to blend with titlebar (0.0 .. 0.3)
// =============================================================================

#define RAIN_BRIGHTNESS   0.68
#define RAIN_DIM_TEXT     0.24
#define SHOW_CARS         0
#define TRAFFIC_SPEED     1.00
#define RAIN_RIVULETS     1.00
#define RAIN_CAMERA_DRIFT 0.70
#define RAIN_TOP_FADE     0.12

const float PI = 3.14159265359;

// ───────────────────────── utilities & color space ─────────────────────────

float sat(float x) { return clamp(x, 0.0, 1.0); }
vec3  sat3(vec3 x) { return clamp(x, 0.0, 1.0); }

vec3 linearToSRGB(vec3 c) {
    c = max(c, vec3(0.0));
    return mix(c * 12.92, 1.055 * pow(c, vec3(1.0 / 2.4)) - 0.055, step(vec3(0.0031308), c));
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

float vnoise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    vec2 u = f * f * (3.0 - 2.0 * f);
    float a = hash12(i);
    float b = hash12(i + vec2(1.0, 0.0));
    float c = hash12(i + vec2(0.0, 1.0));
    float d = hash12(i + vec2(1.0, 1.0));
    return mix(mix(a, b, u.x), mix(c, d, u.x), u.y);
}

float fbm(vec2 p, int octaves) {
    float v = 0.0;
    float amp = 0.5;
    for (int i = 0; i < 5; i++) {
        if (i >= octaves) break;
        v += amp * vnoise(p);
        p = p * 2.03 + vec2(17.1, 9.7);
        amp *= 0.5;
    }
    return v;
}

vec3 aces(vec3 x) {
    return sat3((x * (2.51 * x + 0.03)) / (x * (2.43 * x + 0.59) + 0.14));
}

float sdRoundBox(vec2 p, vec2 b, float r) {
    vec2 q = abs(p) - b + r;
    return length(max(q, 0.0)) + min(max(q.x, q.y), 0.0) - r;
}

vec3 softGlow(vec2 g, vec2 c, vec2 rad, vec3 col, float intensity) {
    vec2 d = (g - c) / max(rad, vec2(1e-4));
    float r2 = dot(d, d);
    if (r2 > 22.0) return vec3(0.0);
    float core = exp(-r2 * 2.3);
    float halo = exp(-r2 * 0.45) * 0.30;
    return col * intensity * (core + halo);
}

// ───────────────────────── Manhattan Architecture (Deep Contrast + Misty Canyon) ─────────────────────────

// Front-facing stepped Midtown skyscraper tower receding into overcast rain mist
vec4 evalMidtownTower(vec2 g, float x0, float x1, float yTop, float yBot,
                      float haze, vec3 tintBase, float winDensity, float seed) {
    float dof = 0.008 + haze * 0.010;
    if (g.x < x0 - dof * 2.0 || g.x > x1 + dof * 2.0 || g.y < yTop - dof * 2.0 || g.y > yBot + dof * 2.0) {
        return vec4(0.0);
    }

    float mx = smoothstep(x0 - dof, x0 + dof, g.x) * (1.0 - smoothstep(x1 - dof, x1 + dof, g.x));
    float my = smoothstep(yTop - dof, yTop + dof, g.y) * (1.0 - smoothstep(yBot - dof, yBot + dof, g.y));
    float a = mx * my;
    if (a < 0.002) return vec4(0.0);

    float u = sat((g.x - x0) / max(x1 - x0, 1e-4));
    float v = sat((g.y - yTop) / max(yBot - yTop, 1e-4));

    vec3 h = hash32(vec2(seed * 3.7, seed * 7.1));
    // Strong architectural chiaroscuro (brighter sky-facing edge, deep shadow inner edge)
    float sideShade = mix(0.55, 1.35, u);
    vec3 col = tintBase * sideShade;

    // Fine horizontal floor stripes & vertical Art-Deco piers
    float nCols = mix(5.0, 12.0, h.x);
    float nRows = mix(16.0, 32.0, h.y);
    float floorBand = 0.78 + 0.22 * sin(v * nRows * PI * 2.0);
    float pierBand  = 0.84 + 0.16 * sin(u * nCols * PI * 2.0);
    col *= floorBand * pierBand;

    // Soft defocused warm office windows (2x2 Gaussian kernel)
    if (winDensity > 0.01) {
        vec2 wc = vec2(u * nCols, v * nRows);
        vec2 baseId = floor(wc - 0.5);
        float inv2s2 = 0.5 / (0.32 * 0.32);
        vec3 winAcc = vec3(0.0);
        for (int oy = 0; oy <= 1; oy++) {
            for (int ox = 0; ox <= 1; ox++) {
                vec2 wid = baseId + vec2(float(ox), float(oy));
                if (wid.x < 0.0 || wid.x >= nCols || wid.y < 0.0) continue;
                vec2 d = wc - (wid + 0.5);
                float w = exp(-dot(d, d) * inv2s2);
                float wh = hash12(wid + vec2(seed * 13.1, seed * 5.7));
                if (wh > 1.0 - winDensity) {
                    float wt = hash12(wid * 2.3 + seed);
                    vec3 wcol = wt < 0.75 ? vec3(1.00, 0.68, 0.20) : vec3(0.70, 0.86, 1.00);
                    winAcc += w * wcol * mix(0.18, 0.45, fract(wh * 17.3));
                }
            }
        }
        col += winAcc * (1.0 - haze * 0.80);
    }

    // Overcast pale-blue rain mist (only strong on genuinely distant towers)
    vec3 skyMist = mix(vec3(0.46, 0.56, 0.66), vec3(0.44, 0.24, 0.18), smoothstep(0.65, 1.0, v));
    col = mix(col, skyMist, haze * haze * 0.90);
    return vec4(col, a);
}

// Perspective side-wall facade receding along the left or right curb toward (vx, hz).
// Foreground stays deep moody charcoal/teal-slate (no washed-out fog on near buildings!).
vec3 evalPerspectiveSideWall(vec2 g, float vx, float hz, float camH, float focal,
                             float wallX, float sideSign) {
    float dx = max(abs(g.x - vx), 0.05);
    float z = wallX * focal / dx;
    float worldY = camH - (g.y - hz) * z / focal;

    // Delay atmospheric fog so foreground walls stay rich & dark (z < 26m = crisp dark!)
    float fogAmt = smoothstep(26.0, 125.0, z);
    bool isLeft = (sideSign < 0.0);

    // Authentic reference asymmetry:
    // Left foreground wall: deep dark cool teal-charcoal masonry & tall dark sky-reflecting bays
    // Right buildings: slightly lighter misty steel-blue glass & warm reflections
    vec3 wallBase = isLeft
        ? vec3(0.005, 0.011, 0.015)
        : vec3(0.016, 0.024, 0.034);

    float bid = floor(z * 0.068 + sideSign * 3.1);
    vec3 bh = hash32(vec2(bid, sideSign * 11.7 + 2.3));
    wallBase *= mix(0.65, 1.35, bh.x);

    // True 3D perspective converging floor ledges & deep shadow cornices
    float floorH = 3.8;
    float fPos = worldY / floorH;
    float fIdx = floor(fPos);
    float fFr = fract(fPos);

    // Strong dark cornice shadow bands (visible on left building mid-height in photo!)
    float cornice = exp(-pow((worldY - 6.4) / 0.55, 2.0)) * 0.85
                  + exp(-pow((worldY - 11.4) / 0.45, 2.0)) * 0.55;

    float bayZ = z * 0.34;
    float bayIdx = floor(bayZ);
    float bayFr = fract(bayZ);

    float inWindow = smoothstep(0.14, 0.30, bayFr) * (1.0 - smoothstep(0.70, 0.86, bayFr))
                   * smoothstep(0.16, 0.32, fFr) * (1.0 - smoothstep(0.68, 0.84, fFr));

    // Upper glass bays catch cool pale-teal overcast sky reflection
    float upperSkyRefl = sat((worldY - 5.5) / 20.0);
    vec3 glassTint = isLeft
        ? vec3(0.028, 0.052, 0.068) * (0.35 + 0.65 * upperSkyRefl)
        : vec3(0.085, 0.115, 0.150) * (0.35 + 0.65 * upperSkyRefl);

    vec3 col = mix(wallBase, glassTint, inWindow * 0.72);
    col *= (1.0 - cornice * 0.82);

    // Ground-floor dark shadow & warm glowing storefront arcade strip (worldY = 1.5 .. 5.2m)
    float wh = hash12(vec2(bayIdx * 3.1 + bid * 7.0, fIdx * 5.3 + sideSign * 13.0));
    bool groundShop = (worldY > 1.2 && worldY < 5.2);
    float litProb = groundShop ? 0.42 : (isLeft ? 0.14 : 0.20);

    if (wh > 1.0 - litProb) {
        float wt = hash12(vec2(bayIdx + 2.1, fIdx * 3.7));
        vec3 wcol = groundShop
            ? (wt < 0.58 ? vec3(1.00, 0.42, 0.10) : (wt < 0.84 ? vec3(0.95, 0.90, 0.82) : vec3(1.00, 0.14, 0.08)))
            : (wt < 0.74 ? vec3(1.00, 0.66, 0.20) : vec3(0.68, 0.84, 1.00));
        float pwr = groundShop ? 0.28 : 0.22;
        col += inWindow * wcol * pwr * (1.0 - fogAmt * 0.75);
    }

    // Crisp dark base along the wet street-level sidewalk (worldY < 2.2m)
    float streetShadow = 1.0 - smoothstep(0.0, 2.6, worldY);
    col *= (1.0 - streetShadow * 0.78);

    // Subtle glowing storefront marquee / awning edge at worldY ~ 4.8m
    float marquee = exp(-pow((worldY - 4.8) / 0.35, 2.0));
    col += marquee * (isLeft ? vec3(0.26, 0.09, 0.06) : vec3(0.20, 0.12, 0.08)) * (1.0 - fogAmt * 0.55);

    // Distant rain mist blend (only far down the avenue)
    vec3 mist = mix(vec3(0.36, 0.46, 0.56), vec3(0.46, 0.24, 0.18), exp(-max(worldY, 0.0) * 0.16));
    return mix(col, mist, fogAmt * 0.86);
}

// ───────────────────────── Rainy Manhattan Avenue Scene ─────────────────────────

vec3 evalNewYorkScene(vec2 gFar, vec2 gMid, float t, float aspect) {
    float ax = aspect;
    float vx = ax * 0.53;
    float hz = 0.44;
    float camH = 7.8;
    float focal = 1.05;
    float roadHalfW = 14.2;

    // ── 1. Bright pale icy silver-blue overcast sky corridor (dramatic contrast vs dark walls!)
    float skyGrad = sat((hz - gFar.y) / max(hz, 0.01));
    float centerGap = exp(-pow((gFar.x - vx) / max(ax * 0.22, 0.18), 2.0));
    vec3 skyCol = mix(vec3(0.24, 0.33, 0.42), vec3(0.64, 0.74, 0.84), centerGap * 0.80 + skyGrad * 0.26);

    float cloud = fbm(vec2(gFar.x * 2.2 + t * 0.005, gFar.y * 3.5 + 1.4), 3);
    skyCol *= (0.90 + 0.16 * cloud);

    // Warm glowing peach-amber distant horizon haze right above the vanishing point
    float hzGlow = exp(-pow((gFar.y - (hz + 0.03)) / 0.09, 2.0))
                 * exp(-pow((gFar.x - vx) / (ax * 0.18), 2.0));
    skyCol += vec3(0.56, 0.22, 0.12) * hzGlow;

    vec3 col = skyCol;

    // ── 2. Layered Midtown skyscrapers framing the bright misty sky gap (clipped along 3D curb!)
    float yCurb = hz + (camH / roadHalfW) * abs(gFar.x - vx) * 1.30 + 0.012;
    if (gFar.y < yCurb + 0.04) {
        // Pale ghost-like distant tower (center-left inside the sky gap)
        vec4 tFar1 = evalMidtownTower(gFar, vx - ax * 0.09, vx - ax * 0.01, 0.12, yCurb, 0.86, vec3(0.14, 0.20, 0.28), 0.05, 11.0);
        col = mix(col, tFar1.rgb, tFar1.a * 0.72);

        // Pale misty distant tower (center-right)
        vec4 tFar2 = evalMidtownTower(gFar, vx + ax * 0.08, vx + ax * 0.17, 0.06, yCurb, 0.78, vec3(0.16, 0.22, 0.30), 0.08, 12.0);
        col = mix(col, tFar2.rgb, tFar2.a * 0.76);

        // Faintest skyscraper spire deep in the rain mist
        vec4 tFar3 = evalMidtownTower(gFar, vx + ax * 0.01, vx + ax * 0.07, 0.28, yCurb, 0.92, vec3(0.18, 0.25, 0.32), 0.0, 13.0);
        col = mix(col, tFar3.rgb, tFar3.a * 0.52);

        // Stepped pale-steel Art Deco tower (mid-left)
        vec4 tMidL = evalMidtownTower(gFar, vx - ax * 0.19, vx - ax * 0.08, -0.04, yCurb, 0.52, vec3(0.06, 0.10, 0.15), 0.16, 14.0);
        col = mix(col, tMidL.rgb, tMidL.a * 0.94);

        // Deep pitch-dark skyscraper on upper-left dotted with crisp warm gold office lights!
        vec4 tDarkL = evalMidtownTower(gFar, vx - ax * 0.31, vx - ax * 0.16, -0.04, yCurb, 0.16, vec3(0.005, 0.009, 0.014), 0.24, 15.0);
        col = mix(col, tDarkL.rgb, tDarkL.a * 0.98);

        // Tall misty steel-blue Manhattan tower rising on the right (brighter & hazier than left!)
        vec4 tMidR = evalMidtownTower(gFar, vx + ax * 0.13, vx + ax * 0.32, -0.04, yCurb, 0.38, vec3(0.05, 0.08, 0.12), 0.20, 16.0);
        col = mix(col, tMidR.rgb, tMidR.a * 0.94);
    }

    // ── 3. Glossy dark rain-soaked multi-lane Manhattan avenue (inside 3D road corridor!)
    if (gFar.y > hz - 0.015) {
        float yOff = max(gFar.y - hz, 0.004);
        float zRoad = camH * focal / yOff;
        float worldX = (gFar.x - vx) * zRoad / focal;

        float inRoad = 1.0 - smoothstep(roadHalfW * 0.88, roadHalfW * 1.18, abs(worldX));
        float roadBlend = smoothstep(hz - 0.010, hz + 0.030, gFar.y) * inRoad;

        // Mirror-like pale silver sky reflection straight down the center lane,
        // falling off sharply into deep glossy wet black asphalt along left & right curbs!
        float skySheen = exp(-pow(worldX / 4.2, 2.0)) * (0.42 + 0.58 * exp(-yOff * 1.4));
        float wetRipple = 0.80 + 0.20 * fbm(vec2(worldX * 0.95, zRoad * 0.16), 3);
        vec3 asphalt = vec3(0.003, 0.004, 0.007)
                     + vec3(0.24, 0.30, 0.38) * skySheen * wetRipple
                     + vec3(0.36, 0.14, 0.06) * exp(-zRoad * 0.020) * exp(-yOff * 6.5) * exp(-pow(worldX / 7.2, 2.0));

        // Subtle blurred white lane lines & soft crosswalk hints
        float laneLine1 = 1.0 - smoothstep(0.05, 0.20, abs(abs(worldX) - 4.4));
        float laneLine2 = 1.0 - smoothstep(0.05, 0.20, abs(worldX));
        float dash = smoothstep(0.24, 0.40, fract(zRoad * 0.085)) * (1.0 - smoothstep(0.75, 0.90, fract(zRoad * 0.085)));
        float laneMark = (laneLine1 * 0.58 + laneLine2 * 0.32) * dash * exp(-zRoad * 0.024);
        asphalt += vec3(0.11, 0.14, 0.17) * laneMark;

        // Soft defocused crosswalk bars (only subtle in mid-ground & bottom-left)
        float cwMid = exp(-pow((zRoad - 36.0) / 2.2, 2.0)) * smoothstep(0.35, 0.65, sin(worldX * 3.0)) * smoothstep(2.0, 6.0, abs(worldX));
        float cwNear = exp(-pow((zRoad - 13.5) / 1.4, 2.0)) * smoothstep(0.35, 0.65, sin(worldX * 2.4)) * step(worldX, -6.5);
        asphalt += vec3(0.12, 0.15, 0.18) * (cwMid * 0.40 + cwNear * 0.35);

        // Atmospheric mist ONLY on genuinely distant pavement (zRoad > 32m!) so foreground stays deep & glossy!
        float roadMist = smoothstep(32.0, 145.0, zRoad);
        vec3 horizonMist = mix(vec3(0.24, 0.30, 0.38), vec3(0.62, 0.32, 0.22), exp(-pow((gFar.x - vx) / (ax * 0.16), 2.0)));
        asphalt = mix(asphalt, horizonMist, roadMist * 0.94);

        col = mix(col, asphalt, roadBlend);
    }

    // ── 4. Near-foreground 3D perspective avenue walls clipped cleanly along the sidewalk curb
    {
        float dof = 0.015;
        float aboveCurb = 1.0 - smoothstep(yCurb - dof, yCurb + dof, gFar.y);

        float leftEdge = vx - ax * 0.28;
        float leftMask = (1.0 - smoothstep(leftEdge - dof, leftEdge + dof, gFar.x)) * aboveCurb;
        if (leftMask > 0.002) {
            vec3 lWall = evalPerspectiveSideWall(gFar, vx, hz, camH, focal, roadHalfW, -1.0);
            col = mix(col, lWall, leftMask);
        }

        float rightEdge = vx + ax * 0.28;
        float rightMask = smoothstep(rightEdge - dof, rightEdge + dof, gFar.x) * aboveCurb;
        if (rightMask > 0.002) {
            vec3 rWall = evalPerspectiveSideWall(gFar, vx, hz, camH, focal, roadHalfW, 1.0);
            col = mix(col, rWall, rightMask);
        }
    }

    // ── 5. Iconic Manhattan streetlamps, traffic signals, storefronts & vivid wet pavement reflections
    // Blazing warm golden-amber streetlamp high on the upper-right (signature focal glow in photo!)
    col += softGlow(gMid, vec2(vx + ax * 0.39, 0.20), vec2(0.028, 0.018), vec3(1.00, 0.64, 0.08), 2.60);
    // Warm orange streetlamp mid-left
    col += softGlow(gMid, vec2(vx - ax * 0.21, 0.40), vec2(0.015, 0.012), vec3(1.00, 0.44, 0.06), 1.45);

    // Vivid emerald-green & crimson/amber traffic lights along right & left avenue sides
    float sigCyc = fract(t * 0.022);
    vec3 sigRight = sigCyc < 0.72 ? vec3(0.05, 1.00, 0.68) : vec3(1.00, 0.10, 0.04);
    col += softGlow(gMid, vec2(vx + ax * 0.32, 0.46), vec2(0.016, 0.013), sigRight, 1.65);
    col += softGlow(gMid, vec2(vx + ax * 0.36, 0.37), vec2(0.024, 0.015), vec3(1.00, 0.24, 0.04), 1.35);
    col += softGlow(gMid, vec2(vx + ax * 0.30, 0.37), vec2(0.018, 0.013), vec3(0.14, 0.96, 0.38), 0.95);
    col += softGlow(gMid, vec2(vx + ax * 0.14, 0.44), vec2(0.012, 0.010), vec3(0.06, 0.98, 0.62), 1.25);
    col += softGlow(gMid, vec2(vx - ax * 0.16, 0.44), vec2(0.012, 0.010), vec3(0.72, 0.96, 0.18), 0.85);

    // Crisp softly-blurred white illuminated storefront sign on mid-left
    {
        vec2 pSign = gMid - vec2(vx - ax * 0.34, 0.55);
        float dSign = sdRoundBox(pSign, vec2(0.022 * ax, 0.030), 0.004);
        float mSign = 1.0 - smoothstep(-0.004, 0.010, dSign);
        col += vec3(0.72, 0.70, 0.68) * mSign * 0.75;
    }

    // Vivid golden-amber & crimson vertical reflections shimmering on the dark wet pavement
    if (gMid.y > hz + 0.04) {
        float yR = gMid.y - hz;
        float shimmer = 0.60 + 0.40 * vnoise(vec2(gMid.x * 62.0, gMid.y * 16.0));
        // Golden amber pool on left-center wet asphalt
        float glowL = exp(-pow((gMid.x - (vx - ax * 0.20)) / (0.055 + yR * 0.11), 2.0))
                    * smoothstep(0.06, 0.24, yR) * exp(-yR * 1.45);
        // Crimson & amber reflection streaks along right wet lane
        float glowR = exp(-pow((gMid.x - (vx + ax * 0.33)) / (0.060 + yR * 0.12), 2.0))
                    * smoothstep(0.05, 0.22, yR) * exp(-yR * 1.50);
        // Soft red glow streak on lower-left wet curb
        float glowLL = exp(-pow((gMid.x - (vx - ax * 0.38)) / (0.050 + yR * 0.08), 2.0))
                     * smoothstep(0.18, 0.36, yR) * exp(-max(yR - 0.35, 0.0) * 2.2);
        col += vec3(1.00, 0.52, 0.04) * glowL * 0.52 * shimmer;
        col += vec3(1.00, 0.10, 0.04) * glowR * 0.34 * shimmer;
        col += vec3(1.00, 0.08, 0.03) * glowLL * 0.26 * shimmer;
        col += sigRight * exp(-pow((gMid.x - (vx + ax * 0.32)) / 0.032, 2.0))
             * smoothstep(0.02, 0.14, yR) * exp(-yR * 3.6) * 0.24 * shimmer;
    }

    return col;
}

// ───────────────────────── Rain-Streaked Wet Glass (High-Contrast Liquid Rivulets + Beads) ─────────────────────────

struct GlassWater {
    vec2  refractOff;
    float rimDark;
    float specHi;
    float dropMask;
};

GlassWater evalRainGlass(vec2 g, float t, float aspect, float resY) {
    GlassWater gw;
    gw.refractOff = vec2(0.0);
    gw.rimDark = 0.0;
    gw.specHi = 0.0;
    gw.dropMask = 0.0;

    // ── 1. Thin, sharp, organic sinuous vertical rainwater streams (24 varied streams)
    const int N_RIV = 24;
    for (int i = 0; i < N_RIV; i++) {
        float fi = float(i);
        vec3 h1 = hash32(vec2(fi * 4.31 + 1.7, 6.3));
        vec3 h2 = hash32(vec2(fi * 7.19 + 2.9, 13.7));
        vec3 h3 = hash32(vec2(fi * 9.83 + 5.1, 21.4));

        // Natural uneven clustering (pairs of close streams + calm clear wet glass gaps)
        float baseX = ((fi + 0.06 + 0.88 * h1.x) / float(N_RIV)) * aspect;
        if (abs(g.x - baseX) > 0.038) continue;

        // Sinuous, slightly kinked liquid trail (multi-octave organic meander)
        float wob = 0.012 * sin(g.y * mix(4.2, 9.2, h1.y) + h1.z * 30.0)
                  + 0.0058 * sin(g.y * mix(14.0, 26.0, h2.x) + h2.y * 40.0)
                  + 0.0025 * sin(g.y * mix(36.0, 58.0, h3.x) + h2.z * 50.0);
        float rx = baseX + wob;
        float dx = g.x - rx;

        // Irregular travelling thickness bulges & thin filaments along the stream
        float flowSpeed = mix(0.8, 1.9, h2.x);
        float surge = 0.58 + 0.52 * sin(g.y * mix(9.0, 17.0, h3.y) - t * flowSpeed + h2.z * 20.0)
                    + 0.18 * sin(g.y * 31.0 - t * flowSpeed * 1.4 + h1.x * 15.0);
        surge = max(surge, 0.25);

        float isPrimary = step(0.45, h3.z);
        float baseW = mix(mix(0.0010, 0.0021, h1.z), mix(0.0024, 0.0046, h1.z * h1.z), isPrimary);
        float halfW = baseW * surge * RAIN_RIVULETS;
        if (halfW < 0.0004 || abs(dx) > halfW * 2.0) continue;

        float u = dx / max(halfW, 1e-4);
        float aU = abs(u);
        float aa = max(1.1 / (halfW * resY), 0.07);
        float inRiv = 1.0 - smoothstep(1.0 - aa, 1.0 + aa, aU);

        if (inRiv > 0.002) {
            gw.refractOff.x -= u * mix(0.011, 0.022, isPrimary) * inRiv;
            gw.refractOff.y -= 0.0028 * sin(g.y * 24.0 - t * 2.0) * inRiv;

            // Razor-crisp dark refractive outline on stream borders (pops dramatically against pale sky!)
            float edgeBand = smoothstep(0.45, 0.94, aU) * inRiv;
            gw.rimDark = max(gw.rimDark, edgeBand * mix(0.72, 0.94, isPrimary));

            // Bright silver liquid-glass specular edge
            float specSide = smoothstep(0.25, 0.70, -u) * (1.0 - smoothstep(0.76, 1.02, -u)) * inRiv;
            gw.specHi = max(gw.specHi, specSide * mix(0.50, 0.85, isPrimary));
        }

        // Sparse, plump, crystal-clear water bead zipping down along primary rivulets (1..2 active at once!)
        if (isPrimary > 0.5) {
            float cycle = mix(20.0, 42.0, h2.y);
            float age = mod(t + h2.z * cycle, cycle);
            float slideDur = mix(1.6, 3.4, h1.y);
            if (age < slideDur) {
                float prog = age / slideDur;
                float stallFreq = mix(2.0, 3.8, h2.x);
                float phi = h1.z * 6.2831;
                float pWarp = sat(prog + (0.82 / (stallFreq * 6.2831)) * (sin(prog * stallFreq * 6.2831 + phi) - sin(phi)));
                float by = mix(-0.04, 1.06, pWarp);
                float br = mix(0.0058, 0.0110, h2.z);
                if (abs(g.y - by) < br * 2.2) {
                    float bWob = 0.012 * sin(by * mix(4.2, 9.2, h1.y) + h1.z * 30.0)
                               + 0.0058 * sin(by * mix(14.0, 26.0, h2.x) + h2.y * 40.0)
                               + 0.0025 * sin(by * mix(36.0, 58.0, h3.x) + h2.z * 50.0);
                    vec2 d = (g - vec2(baseX + bWob, by)) / br;
                    float st = 1.55;
                    float py = d.y < 0.0 ? d.y / st : d.y / (1.0 + (st - 1.0) * 0.25);
                    vec2 q = vec2(d.x * (1.0 + max(-py, 0.0) * 0.35), py);
                    float l = length(q);
                    float baa = max(1.2 / (br * resY), 0.022);
                    float bm = 1.0 - smoothstep(1.0 - baa, 1.0 + baa, l);
                    if (bm > gw.dropMask) {
                        gw.dropMask = bm;
                        float nz = sqrt(sat(1.0 - dot(q * 0.90, q * 0.90)));
                        float edge = 1.0 - nz;
                        gw.refractOff = -q * (0.034 + br * 2.4);
                        gw.rimDark = max(gw.rimDark, smoothstep(0.16, 0.70, edge) * 0.94 * bm);
                        vec3 n = normalize(vec3(q * 0.90, max(nz, 0.08)));
                        float sp = pow(sat(dot(n, normalize(vec3(-0.35, -0.75, 0.55)))), 115.0);
                        gw.specHi = max(gw.specHi, sp * 1.55 * bm);
                    }
                }
            }
        }
    }

    // ── 2. Crisp clear clinging droplets (rare prominent jewel beads + patchy fine sparkle mist)
    const float scales[3]    = float[3](22.0, 58.0, 130.0);
    const float densities[3] = float[3](0.055, 0.12, 0.26);
    for (int L = 0; L < 3; L++) {
        float sc = scales[L];
        vec2 p = g * sc;
        vec2 id = floor(p);
        vec2 f = fract(p) - 0.5;
        vec3 h = hash32(id + float(L) * 23.1 + 4.7);
        float patchMask = (L == 2) ? smoothstep(0.34, 0.76, fbm(g * 2.6 + 5.1, 3)) : 1.0;
        if (h.x > densities[L] * patchMask) continue;

        float rad = (L == 0) ? mix(0.095, 0.195, h.z * h.z) : mix(0.095, 0.22, h.z * h.z);
        vec2 c = (h.xy - 0.5) * (1.0 - 2.0 * rad) * 0.88;
        vec2 d = (f - c) / rad;
        d.y /= (d.y < 0.0 ? 1.24 : 1.0);
        float l = length(d);
        float aa = max(1.2 * sc / (rad * resY), 0.04);
        float m = 1.0 - smoothstep(1.0 - aa, 1.0 + aa, l);
        if (m > gw.dropMask) {
            gw.dropMask = m;
            float nz = sqrt(sat(1.0 - dot(d * 0.88, d * 0.88)));
            float edge = 1.0 - nz;
            gw.refractOff = -d * (0.024 + (rad / sc) * 2.0);
            gw.rimDark = max(gw.rimDark, smoothstep(0.16, 0.74, edge) * 0.92 * m);
            vec3 n = normalize(vec3(d * 0.88, max(nz, 0.08)));
            float sp = pow(sat(dot(n, normalize(vec3(-0.35, -0.75, 0.55)))), 105.0);
            gw.specHi = max(gw.specHi, sp * 1.45 * m);
        }
    }

    return gw;
}

// ───────────────────────── main shader ─────────────────────────

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 res = max(iResolution.xy, vec2(1.0));
    vec2 uvScreen = fragCoord / res;
    vec2 uvTop = uvScreen;
    float aspect = res.x / res.y;
    float t = iTime;

    vec2 drift = vec2(
        sin(t * 0.067) * 0.55 + sin(t * 0.123 + 1.4) * 0.45,
        cos(t * 0.059 + 0.9) * 0.55 + sin(t * 0.101 + 2.2) * 0.45
    ) * RAIN_CAMERA_DRIFT;

    vec2 uvFar   = (uvTop - 0.5) / 1.015 + 0.5 + drift * 0.004;
    vec2 uvMid   = (uvTop - 0.5) / 1.022 + 0.5 + drift * 0.009;
    vec2 uvGlass = (uvTop - 0.5) / 1.032 + 0.5 + drift * 0.018;

    vec2 gFar   = vec2(uvFar.x * aspect, uvFar.y);
    vec2 gMid   = vec2(uvMid.x * aspect, uvMid.y);
    vec2 gGlass = vec2(uvGlass.x * aspect, uvGlass.y);

    GlassWater gw = evalRainGlass(gGlass, t, aspect, res.y);

    vec2 glassWave = vec2(vnoise(gGlass * 14.0) - 0.5, vnoise(gGlass * 14.0 + 7.3) - 0.5) * 0.0022;
    vec2 totalRefr = glassWave + gw.refractOff;

    vec3 col = evalNewYorkScene(gFar + totalRefr, gMid + totalRefr, t, aspect);

    // Glossy dark TIR outlines & crisp bright catchlights on rivulets and droplets
    float lum = dot(col, vec3(0.2126, 0.7152, 0.0722));
    col *= (1.0 - gw.rimDark * 0.90);
    col += gw.specHi * (vec3(0.26, 0.33, 0.42) + col * 1.15 + lum * 0.55);

    // Subtle fine rain streaks falling outside in the canyon
    float rainP = gFar.x * 280.0 + gFar.y * 16.0;
    float rCol = floor(rainP);
    float rLx = fract(rainP) - 0.5;
    vec3 rh = hash32(vec2(rCol, 13.7));
    float rW = (gFar.y - t * (0.48 + 0.25 * rh.y)) * (3.0 + 2.0 * rh.z) + rh.x * 19.0;
    float rV = fract(rW);
    float rStreak = smoothstep(0.0, 0.04, rV) * (1.0 - smoothstep(0.06, 0.14, rV))
                  * (1.0 - smoothstep(0.10, 0.35, abs(rLx))) * step(0.58, rh.x);
    col += rStreak * (col * 0.48 + vec3(0.04, 0.06, 0.08)) * 0.36;

    // Filmic ACES tone mapping, vignette, fine film grain -> exact sRGB
    col = aces(col * 1.12);
    vec2 vc = (uvTop - 0.5) * vec2(aspect, 1.0) / max(aspect, 1.0);
    col *= 1.0 - smoothstep(0.28, 0.90, length(vc)) * 0.42;
    float grain = hash12(fragCoord + fract(t * 7.13) * 1000.0) - 0.5;
    col = max(col + grain * 0.004, 0.0);

    vec3 bg = linearToSRGB(col) * RAIN_BRIGHTNESS;
    if (RAIN_DIM_TEXT > 0.001) {
        float maxC = max(bg.r, max(bg.g, bg.b));
        bg /= (1.0 + maxC * RAIN_DIM_TEXT);
    }
    if (RAIN_TOP_FADE > 0.001) {
        float topFade = smoothstep(0.0, RAIN_TOP_FADE, uvTop.y);
        bg = mix(iBackgroundColor, bg, topFade);
    }

    // Composite behind Ghostty terminal content with crisp text legibility
    vec4 term = texture(iChannel0, uvScreen);
    vec3 termStraight = term.rgb / max(term.a, 0.001);
    float distPremul   = length(term.rgb - iBackgroundColor * term.a);
    float distStraight = length(termStraight - iBackgroundColor);
    float bgDiff       = min(distPremul, distStraight);
    float fgMask       = smoothstep(0.015, 0.14, bgDiff);

    vec3 finalRgb = mix(bg, termStraight, fgMask);
    fragColor = vec4(finalRgb, 1.0);
}
