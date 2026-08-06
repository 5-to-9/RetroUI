import SwiftUI
import UIKit

/// Deterministic fine noise overlay.
///
/// The tile is generated procedurally from a fixed seed (SplitMix64), so every
/// render and every test run sees identical pixels — no asset to ship, no moiré
/// surprises from mis-scaled artwork.
public struct RetroNoise: ViewModifier {
    @Environment(\.retroTheme) private var theme

    public var opacity: Double?

    public init(opacity: Double? = nil) {
        self.opacity = opacity
    }

    public func body(content: Content) -> some View {
        content.overlay {
            Image(uiImage: Self.tiledNoiseImage(seed: theme.texture.seed))
                .resizable(resizingMode: .tile)
                .opacity(resolvedOpacity)
                .blendMode(.overlay)
                .allowsHitTesting(false)
        }
    }

    private var resolvedOpacity: Double {
        opacity ?? theme.texture.noiseOpacity
    }

    /// Returns a cached 32×32 monochrome noise tile for the given seed.
    /// `resizable(.tile)` scales it up on Retina without re-randomizing.
    static func tiledNoiseImage(seed: UInt64) -> UIImage {
        cacheLock.lock()
        defer { cacheLock.unlock() }
        if let cached = noiseCache[seed] {
            return cached
        }
        let image = noiseImage(seed: seed, size: 32)
        noiseCache[seed] = image
        return image
    }

    private static var noiseCache: [UInt64: UIImage] = [:]
    private static let cacheLock = NSLock()

    /// Generates a deterministic monochrome noise image.
    static func noiseImage(seed: UInt64, size: Int) -> UIImage {
        var rng = SplitMix64(seed: seed)
        let bytesPerPixel = 4
        var data = [UInt8](repeating: 0, count: size * size * bytesPerPixel)

        for y in 0..<size {
            for x in 0..<size {
                let value = UInt8(rng.next() & 0xFF)
                let offset = (y * size + x) * bytesPerPixel
                data[offset + 0] = value
                data[offset + 1] = value
                data[offset + 2] = value
                data[offset + 3] = 255
            }
        }

        let colorSpace = CGColorSpaceCreateDeviceRGB()
        let bitmapInfo = CGBitmapInfo(rawValue: CGImageAlphaInfo.premultipliedLast.rawValue)
        let context = CGContext(
            data: &data,
            width: size,
            height: size,
            bitsPerComponent: 8,
            bytesPerRow: size * bytesPerPixel,
            space: colorSpace,
            bitmapInfo: bitmapInfo.rawValue
        )!

        let cgImage = context.makeImage()!
        return UIImage(cgImage: cgImage)
    }
}

/// SplitMix64, a tiny deterministic PRNG (Steele et al.). Not cryptographic.
struct SplitMix64: RandomNumberGenerator {
    private var state: UInt64

    init(seed: UInt64) {
        state = seed
    }

    mutating func next() -> UInt64 {
        state &+= 0x9E3779B97F4A7C15
        var z = state
        z = (z ^ (z >> 30)) &* 0xBF58476D1CE4E5B9
        z = (z ^ (z >> 27)) &* 0x94D049BB133111EB
        return z ^ (z >> 31)
    }
}

public extension View {
    /// Applies a subtle, deterministic noise texture over this view.
    func retroNoise(opacity: Double? = nil) -> some View {
        modifier(RetroNoise(opacity: opacity))
    }
}

#Preview {
    RoundedRectangle(cornerRadius: 12, style: .continuous)
        .fill(Color(hex: "#D5D9DF"))
        .frame(width: 220, height: 120)
        .retroNoise(opacity: 0.12)
        .padding()
        .retroTheme(.retinaClassic)
}
