#!/usr/bin/env swift
// Bakes any macOS font (installed name or .ttf/.otf/.ttc file path) and text string
// into an isotropic 160x40 8-bit Signed Distance Field (packed into 1600 uint32 words)
// for shaders/cosmic_nebula.glsl.

import CoreGraphics
import CoreText
import Foundation

let args = CommandLine.arguments

func printUsage() {
    let msg = """
    Usage:
      bake-emblem-sdf.swift --list [filter]
      bake-emblem-sdf.swift <text> <font-name-or-path>
    """
    FileHandle.standardError.write((msg + "\n").data(using: .utf8)!)
}

if args.count >= 2 && args[1] == "--list" {
    let filter = args.count >= 3 ? args[2] : ""
    let names = (CTFontManagerCopyAvailablePostScriptNames() as? [String] ?? []).sorted()
    for name in names {
        if filter.isEmpty || name.localizedCaseInsensitiveContains(filter) {
            print(name)
        }
    }
    exit(0)
}

guard args.count >= 3 else {
    printUsage()
    exit(1)
}

let text = args[1]
let fontSpec = args[2]

if text.isEmpty {
    FileHandle.standardError.write("Error: text must not be empty.\n".data(using: .utf8)!)
    exit(1)
}

// Resolve font from file path, PostScript name, or family name
func loadFont(spec: String, size: CGFloat) -> CTFont? {
    // 1) Direct file path (.ttf / .otf / .ttc)
    let expandedPath = (spec as NSString).expandingTildeInPath
    if FileManager.default.fileExists(atPath: expandedPath) {
        let url = URL(fileURLWithPath: expandedPath) as CFURL
        if let descs = CTFontManagerCreateFontDescriptorsFromURL(url) as? [CTFontDescriptor],
           let first = descs.first {
            return CTFontCreateWithFontDescriptor(first, size, nil)
        }
    }

    // 2) Exact PostScript name match
    let available = Set(CTFontManagerCopyAvailablePostScriptNames() as? [String] ?? [])
    if available.contains(spec) {
        return CTFontCreateWithName(spec as CFString, size, nil)
    }

    // 3) Case-insensitive PostScript name match
    if let match = available.first(where: { $0.caseInsensitiveCompare(spec) == .orderedSame }) {
        return CTFontCreateWithName(match as CFString, size, nil)
    }

    // 4) Family name lookup via CTFontDescriptor
    let attrs: [CFString: Any] = [kCTFontFamilyNameAttribute: spec as CFString]
    let desc = CTFontDescriptorCreateWithAttributes(attrs as CFDictionary)
    let font = CTFontCreateWithFontDescriptor(desc, size, nil)
    let resolvedFamily = CTFontCopyFamilyName(font) as String
    let resolvedPS = CTFontCopyPostScriptName(font) as String
    if resolvedFamily.caseInsensitiveCompare(spec) == .orderedSame ||
       resolvedPS.localizedCaseInsensitiveContains(spec) {
        return font
    }

    // 5) Partial PostScript name match fallback
    if let partial = available.sorted().first(where: { $0.localizedCaseInsensitiveContains(spec) }) {
        return CTFontCreateWithName(partial as CFString, size, nil)
    }

    return nil
}

guard let probeFont = loadFont(spec: fontSpec, size: 100.0) else {
    FileHandle.standardError.write("Error: font '\(fontSpec)' not found. Run with --list-fonts to see installed fonts.\n".data(using: .utf8)!)
    exit(2)
}

let resolvedFontName = CTFontCopyPostScriptName(probeFont) as String

// Output SDF grid (isotropic 4:1 aspect ratio -> square texels in world space!)
let outW = 160
let outH = 40
let ss = 4
let w = outW * ss // 640
let h = outH * ss // 160

// Measure exact tight glyph path bounds at probe size 100pt
func makeLine(str: String, font: CTFont) -> CTLine {
    let attrs: [NSAttributedString.Key: Any] = [
        NSAttributedString.Key(kCTFontAttributeName as String): font,
        NSAttributedString.Key(kCTForegroundColorAttributeName as String): CGColor(gray: 1.0, alpha: 1.0),
    ]
    let attrStr = NSAttributedString(string: str, attributes: attrs)
    return CTLineCreateWithAttributedString(attrStr)
}

let probeLine = makeLine(str: text, font: probeFont)
let probeBounds = CTLineGetBoundsWithOptions(probeLine, .useGlyphPathBounds)

guard probeBounds.width > 0.1 && probeBounds.height > 0.1 else {
    FileHandle.standardError.write("Error: text '\(text)' produced empty glyph bounds.\n".data(using: .utf8)!)
    exit(3)
}

// Fit cleanly inside the 640x160 canvas with generous padding so SDF spread never clips
let maxDrawH: CGFloat = 112.0 // ~70% of inner opening height (bold & balanced inside frame)
let maxDrawW: CGFloat = 568.0 // leaves 36px margin on each side for SDF spread
let scaleH = maxDrawH / probeBounds.height
let scaleW = maxDrawW / probeBounds.width
let finalScale = min(scaleH, scaleW)
let finalFontSize = 100.0 * finalScale

guard let finalFont = loadFont(spec: fontSpec, size: finalFontSize) else {
    FileHandle.standardError.write("Error: failed to instantiate font at size \(finalFontSize).\n".data(using: .utf8)!)
    exit(4)
}

let finalLine = makeLine(str: text, font: finalFont)
let bounds = CTLineGetBoundsWithOptions(finalLine, .useGlyphPathBounds)

// Render white text onto black 8-bit grayscale CoreGraphics canvas (640x160)
let colorSpace = CGColorSpaceCreateDeviceGray()
var bitmap = [UInt8](repeating: 0, count: w * h)

bitmap.withUnsafeMutableBytes { rawPtr in
    guard let ctx = CGContext(
        data: rawPtr.baseAddress,
        width: w,
        height: h,
        bitsPerComponent: 8,
        bytesPerRow: w,
        space: colorSpace,
        bitmapInfo: CGImageAlphaInfo.none.rawValue
    ) else {
        FileHandle.standardError.write("Error: failed to create CGContext.\n".data(using: .utf8)!)
        exit(5)
    }

    ctx.setFillColor(gray: 0.0, alpha: 1.0)
    ctx.fill(CGRect(x: 0, y: 0, width: w, height: h))
    ctx.setAllowsAntialiasing(true)
    ctx.setShouldAntialias(true)
    ctx.setAllowsFontSmoothing(false)

    // Center the tight glyph bounding box inside the canvas
    let drawX = (CGFloat(w) - bounds.width) * 0.5 - bounds.origin.x
    let drawY = (CGFloat(h) - bounds.height) * 0.5 - bounds.origin.y

    ctx.textMatrix = .identity
    ctx.textPosition = CGPoint(x: drawX, y: drawY)
    CTLineDraw(finalLine, ctx)
}

// Felzenszwalb & Huttenlocher exact O(N) 1D squared Euclidean Distance Transform
let INF: Float = 1e12

func edt1D(_ f: [Float], _ n: Int, _ d: inout [Float], _ v: inout [Int], _ z: inout [Float]) {
    var k = 0
    v[0] = 0
    z[0] = -INF
    z[1] = INF

    for q in 1..<n {
        let fq = f[q]
        var s: Float = 0.0
        while true {
            let vk = v[k]
            s = ((fq + Float(q * q)) - (f[vk] + Float(vk * vk))) / Float(2 * (q - vk))
            if s <= z[k] {
                k -= 1
            } else {
                break
            }
        }
        k += 1
        v[k] = q
        z[k] = s
        z[k + 1] = INF
    }

    k = 0
    for q in 0..<n {
        while z[k + 1] < Float(q) {
            k += 1
        }
        let dq = Float(q - v[k])
        d[q] = dq * dq + f[v[k]]
    }
}

func edt2D(_ grid: inout [Float], width: Int, height: Int) {
    let maxDim = max(width, height)
    var f = [Float](repeating: 0, count: maxDim)
    var d = [Float](repeating: 0, count: maxDim)
    var v = [Int](repeating: 0, count: maxDim)
    var z = [Float](repeating: 0, count: maxDim + 1)

    // Transform along columns
    for x in 0..<width {
        for y in 0..<height {
            f[y] = grid[y * width + x]
        }
        edt1D(f, height, &d, &v, &z)
        for y in 0..<height {
            grid[y * width + x] = d[y]
        }
    }

    // Transform along rows
    for y in 0..<height {
        let rowOff = y * width
        for x in 0..<width {
            f[x] = grid[rowOff + x]
        }
        edt1D(f, width, &d, &v, &z)
        for x in 0..<width {
            grid[rowOff + x] = d[x]
        }
    }
}

// Convert CGBitmapContext top-down rows into bottom-up (+y UP) inside/outside distance fields
var outField = [Float](repeating: 0, count: w * h)
var inField  = [Float](repeating: 0, count: w * h)

for y in 0..<h {
    let srcRow = (h - 1 - y) * w // flip Y so y=0 is bottom, y=h-1 is top
    let dstRow = y * w
    for x in 0..<w {
        let cov = Float(bitmap[srcRow + x]) / 255.0
        if cov >= 0.5 {
            outField[dstRow + x] = 0.0
            inField[dstRow + x]  = INF
        } else {
            outField[dstRow + x] = INF
            inField[dstRow + x]  = 0.0
        }
    }
}

edt2D(&outField, width: w, height: h)
edt2D(&inField,  width: w, height: h)

// Spread = 6.0 output texels = 24.0 supersampled pixels
let spreadTexels: Float = 6.0
let spreadSS: Float = spreadTexels * Float(ss)

// Downsample 4x4 supersampled SDF into 160x40 uint8 array (128 = zero contour)
var outBytes = [UInt8](repeating: 255, count: outW * outH)
for oy in 0..<outH {
    for ox in 0..<outW {
        var sum: Float = 0.0
        let baseY = oy * ss
        let baseX = ox * ss
        for dy in 0..<ss {
            let row = (baseY + dy) * w + baseX
            for dx in 0..<ss {
                let idx = row + dx
                let dOut = sqrtf(outField[idx])
                let dIn  = sqrtf(inField[idx])
                // Subtract 0.5px boundary offset so zero-contour lies cleanly on pixel edge
                let sd: Float
                if dOut > 0.0 {
                    sd = max(dOut - 0.5, 0.0)
                } else {
                    sd = -max(dIn - 0.5, 0.0)
                }
                sum += sd
            }
        }
        let avgSd = sum / Float(ss * ss)
        let norm = max(-1.0, min(1.0, avgSd / spreadSS))
        let q = Int(round((norm * 0.5 + 0.5) * 255.0))
        outBytes[oy * outW + ox] = UInt8(max(0, min(255, q)))
    }
}

// Compute isotropic world-space dimensions matching cosmic_nebula.glsl
let sdfHalfY: Double = 0.092
let sdfHalfX: Double = sdfHalfY * Double(outW) / Double(outH) // 0.368
let worldPerTexel: Double = (2.0 * sdfHalfY) / Double(outH)   // 0.0046
let sdfRange: Double = Double(spreadTexels) * worldPerTexel   // 0.0276

// Auto-fit rounded rectangle frame width tightly around the rendered text bounds
let occupiedHalfWorldX = (Double(bounds.width) / Double(h)) * sdfHalfY
let frameHalfX = max(0.22, min(0.425, occupiedHalfWorldX + 0.062))

// Pack 4 bytes per uint32 (little-endian)
let wordCount = (outW * outH) / 4
var words = [UInt32]()
words.reserveCapacity(wordCount)
for i in 0..<wordCount {
    let b0 = UInt32(outBytes[i * 4 + 0])
    let b1 = UInt32(outBytes[i * 4 + 1])
    let b2 = UInt32(outBytes[i * 4 + 2])
    let b3 = UInt32(outBytes[i * 4 + 3])
    words.append(b0 | (b1 << 8) | (b2 << 16) | (b3 << 24))
}

let safeText = text.replacingOccurrences(of: "*/", with: "").replacingOccurrences(of: "\n", with: " ")
let safeFont = resolvedFontName.replacingOccurrences(of: "*/", with: "").replacingOccurrences(of: "\n", with: " ")

var out = ""
out += "// BEGIN CN_TEXT_CONFIG (auto-managed by scripts/set-cosmic-nebula-text.sh)\n"
out += "// Current text: \"\(safeText)\" | font: \"\(safeFont)\"\n"
out += "#define CN_USE_BAKED_SDF 1\n"
out += "#define CN_SDF_W         \(outW)\n"
out += "#define CN_SDF_H         \(outH)\n"
out += String(format: "#define CN_SDF_HALF_X    %.5f\n", sdfHalfX)
out += String(format: "#define CN_SDF_HALF_Y    %.5f\n", sdfHalfY)
out += String(format: "#define CN_SDF_RANGE     %.5f\n", sdfRange)
out += String(format: "#define CN_FRAME_HALF_X  %.5f\n", frameHalfX)
out += "const uint CN_SDF_DATA[\(wordCount)] = uint[\(wordCount)](\n"

let perLine = 10
for i in stride(from: 0, to: wordCount, by: perLine) {
    let end = min(i + perLine, wordCount)
    var line = "    "
    for j in i..<end {
        line += String(format: "0x%08Xu", words[j])
        if j + 1 < wordCount {
            line += ","
            if j + 1 < end { line += " " }
        }
    }
    out += line + "\n"
}
out += ");\n"
out += "// END CN_TEXT_CONFIG\n"

print(out, terminator: "")
FileHandle.standardError.write("Baked \"\(safeText)\" with font \"\(safeFont)\" (frameHalfX=\(String(format: "%.3f", frameHalfX)))\n".data(using: .utf8)!)
