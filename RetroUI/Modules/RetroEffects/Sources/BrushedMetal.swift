import SwiftUI
import UIKit
import RetroTheme

/// Procedural brushed-metal material for circular control knobs.
///
/// Generates a deterministic silver disc: a specular radial gradient (bright
/// upper-left), fine concentric machined grooves, subtle angular noise, and a
/// darker rim — the classic iOS 6 slider/volume knob. No image asset ships.
public enum RetroBrushedMetal {
    /// Returns a cached square disc image for the given seed and pixel size.
    public static func disc(seed: UInt64, pixels: Int) -> UIImage {
        cacheLock.lock()
        defer { cacheLock.unlock() }
        let key = "\(seed)-\(pixels)"
        if let cached = discCache[key] {
            return cached
        }
        let image = discImage(seed: seed, pixels: pixels)
        discCache[key] = image
        return image
    }

    /// Generates a square disc image; pixels outside the circle are transparent.
    ///
    /// Reconstruction of the classic knob: domed radial shading (light center,
    /// darker edge), a broad specular sheen toward the upper-left, and lathed
    /// concentric rings that tighten toward the center (like machined rings on
    /// a record), with subtle per-ring variation.
    public static func discImage(seed: UInt64, pixels: Int) -> UIImage {
        let ringCount = 34.0

        func ringValue(_ ring: Int) -> Double {
            hashValue(seed, ring, 1)
        }

        var data = [UInt8](repeating: 0, count: pixels * pixels * 4)
        let center = Double(pixels) / 2
        let maxRadius = Double(pixels) / 2

        for y in 0..<pixels {
            for x in 0..<pixels {
                let dx = Double(x) + 0.5 - center
                let dy = Double(y) + 0.5 - center
                let radius = (dx * dx + dy * dy).squareRoot()
                guard radius <= maxRadius else { continue }

                let rn = radius / maxRadius

                // Domed radial shading: light center, darker edge, darkest along
                // the lower edge (light source above-left).
                let angle = atan2(dy, dx)
                var value = 210.0 - 52.0 * pow(rn, 1.4)
                value -= 12.0 * (0.5 + 0.5 * sin(angle))

                // Broad, low-contrast sheen offset toward the upper-left.
                let shx = (Double(x) + 0.5 - (center - maxRadius * 0.30)) / maxRadius
                let shy = (Double(y) + 0.5 - (center - maxRadius * 0.30)) / maxRadius
                value += 22.0 * exp(-(shx * shx + shy * shy) / 0.16)

                // Lathed concentric rings that tighten toward the center:
                // ring spacing follows pow(rn, 0.68), so rings are closer near
                // the hub. Thin dark grooves at each ring, with per-ring noise.
                let ringPhase = pow(rn, 0.68) * ringCount
                let ring = Int(ringPhase)
                let frac = ringPhase - Double(ring)
                let groove = abs(frac - 0.5) < 0.14 ? -7.0 : 1.5
                value += groove
                value += (ringValue(ring) - 0.5) * 2.0

                // Legible dark metal rim.
                if rn > 1 - 0.05 {
                    let t = min((rn - (1 - 0.05)) / 0.05, 1)
                    let smooth = t * t * (3 - 2 * t)
                    value *= 1.0 - 0.20 * smooth
                }

                let clamped = min(max(value, 0), 255)
                let alpha: UInt8 = 255
                let premultiplied = UInt8(clamped * Double(alpha) / 255)

                let offset = (y * pixels + x) * 4
                data[offset + 0] = premultiplied
                data[offset + 1] = premultiplied
                data[offset + 2] = premultiplied
                data[offset + 3] = alpha
            }
        }

        let colorSpace = CGColorSpaceCreateDeviceRGB()
        let bitmapInfo = CGBitmapInfo(rawValue: CGImageAlphaInfo.premultipliedLast.rawValue)
        let context = CGContext(
            data: &data,
            width: pixels,
            height: pixels,
            bitsPerComponent: 8,
            bytesPerRow: pixels * 4,
            space: colorSpace,
            bitmapInfo: bitmapInfo.rawValue
        )!

        return UIImage(cgImage: context.makeImage()!)
    }

    /// Deterministic hash of a ring index into `0...1`.
    private static func hashValue(_ seed: UInt64, _ ring: Int, _ channel: Int) -> Double {
        var x = UInt64(bitPattern: Int64(ring)) &* 0x9E3779B97F4A7C15
        x ^= UInt64(bitPattern: Int64(channel)) &+ seed
        x = (x ^ (x >> 30)) &* 0xBF58476D1CE4E5B9
        x = (x ^ (x >> 27)) &* 0x94D049BB133111EB
        return Double((x ^ (x >> 31)) % 1000) / 1000.0
    }

    private static var discCache: [String: UIImage] = [:]
    private static let cacheLock = NSLock()
}

#Preview {
    HStack(spacing: 20) {
        Image(uiImage: RetroBrushedMetal.disc(seed: 6, pixels: 96))
            .resizable()
            .interpolation(.medium)
            .frame(width: 60, height: 60)
        Image(uiImage: RetroBrushedMetal.disc(seed: 6, pixels: 96))
            .resizable()
            .interpolation(.medium)
            .frame(width: 30, height: 30)
    }
    .padding()
    .retroLinenBackground()
    .retroTheme(.retinaClassic)
}
