import SwiftUI
import UIKit
import RetroTheme

/// The Retina Classic canvas: a blue-grey gradient overlaid with fine vertical
/// woven fabric fibers and deterministic noise.
///
/// The fabric is a procedurally generated tiled image (per the token spec
/// `texture.linen.type = procedural-tile`), which renders reliably in snapshot
/// layer captures — unlike a `Canvas`-based draw.
public struct RetroLinenBackground: View {
    @Environment(\.retroTheme) private var theme

    public init() {}

    public var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    theme.colors.background.linenLight,
                    theme.colors.background.canvas,
                    theme.colors.background.linenDark,
                ],
                startPoint: .top,
                endPoint: .bottom
            )

            Image(uiImage: Self.tiledLinenImage(seed: theme.texture.seed))
                .resizable(resizingMode: .tile)
                .blendMode(.overlay)
                .opacity(theme.texture.linenOpacity)
                .allowsHitTesting(false)
        }
        .retroNoise()
        .ignoresSafeArea()
    }

    /// Returns a cached woven-fabric tile for the given seed.
    static func tiledLinenImage(seed: UInt64) -> UIImage {
        cacheLock.lock()
        defer { cacheLock.unlock() }
        if let cached = linenCache[seed] {
            return cached
        }
        let image = linenTileImage(seed: seed)
        linenCache[seed] = image
        return image
    }

    /// Generates an 8×8 tile of broad vertical woven threads (~6pt wide, ~2pt
    /// gaps) with weaker horizontal cross-fibers on transparency, matching the
    /// iOS 6 fabric thread width.
    static func linenTileImage(seed: UInt64) -> UIImage {
        let size = 8
        var rng = SplitMix64(seed: seed)
        var data = [UInt8](repeating: 0, count: size * size * 4)

        for y in 0..<size {
            for x in 0..<size {
                let offset = (y * size + x) * 4
                let warp = x < 5      // vertical thread (5pt, 3pt gap; period 8pt)
                let weft = y < 5      // horizontal thread (5pt, 3pt gap; period 8pt)
                let showWarp: Bool
                if warp && weft {
                    showWarp = (x + y) % 2 == 0   // plain-weave over/under
                } else {
                    showWarp = warp
                }
                if showWarp || weft {
                    let alpha: UInt8 = 95
                    let shade = 184 + Int(rng.next() % 30)
                    let premultiplied = UInt8(Int(shade) * Int(alpha) / 255)
                    data[offset + 0] = premultiplied
                    data[offset + 1] = premultiplied
                    data[offset + 2] = premultiplied
                    data[offset + 3] = alpha
                }
            }
        }

        let colorSpace = CGColorSpaceCreateDeviceRGB()
        let bitmapInfo = CGBitmapInfo(rawValue: CGImageAlphaInfo.premultipliedLast.rawValue)
        let context = CGContext(
            data: &data,
            width: size,
            height: size,
            bitsPerComponent: 8,
            bytesPerRow: size * 4,
            space: colorSpace,
            bitmapInfo: bitmapInfo.rawValue
        )!

        return UIImage(cgImage: context.makeImage()!)
    }

    private static var linenCache: [UInt64: UIImage] = [:]
    private static let cacheLock = NSLock()
}

public extension View {
    /// Fills the background with the Retina Classic linen canvas.
    func retroLinenBackground() -> some View {
        background(RetroLinenBackground())
    }
}

#Preview {
    RetroLinenBackground()
        .frame(width: 320, height: 480)
        .retroTheme(.retinaClassic)
}
