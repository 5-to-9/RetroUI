import SwiftUI

/// Texture calibration for the Retina Classic theme.
///
/// Values mirror `Tokens/retina-classic-starter-tokens.json` under
/// `texture.*`. All textures are procedural, so `seed` keeps renders
/// deterministic and no image assets ship.
public struct RetroTexture: Sendable, Equatable {
    public var noiseOpacity: Double
    public var linenTileWidth: CGFloat
    public var linenTileHeight: CGFloat
    public var linenForeground: Color
    public var linenBackground: Color
    public var linenOpacity: Double
    public var seed: UInt64

    public static let retinaClassic = RetroTexture(
        noiseOpacity: 0.025,
        linenTileWidth: 4,
        linenTileHeight: 4,
        linenForeground: .init(hex: "#CDD2D9"),
        linenBackground: .init(hex: "#E0E3E8"),
        linenOpacity: 0.30,
        seed: 6
    )

    public init(
        noiseOpacity: Double, linenTileWidth: CGFloat, linenTileHeight: CGFloat, linenForeground: Color,
        linenBackground: Color, linenOpacity: Double, seed: UInt64
    ) {
        self.noiseOpacity = noiseOpacity
        self.linenTileWidth = linenTileWidth
        self.linenTileHeight = linenTileHeight
        self.linenForeground = linenForeground
        self.linenBackground = linenBackground
        self.linenOpacity = linenOpacity
        self.seed = seed
    }
}
